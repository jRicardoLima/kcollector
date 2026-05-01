module kcollector.pipeline.build_parses;
import kcollector.core.types;
import kcollector.pipeline.parser : LogParser;
import kcollector.parsers.jsonlog : JsonLogParser;
import kcollector.parsers.opentelemetry : OpenTelemetry;
import kcollector.parsers.prometheus : Prometheus;
import kcollector.exceptions.build_parses_exception : BuildParsesException;

class BuildParses 
{
    private enum : string {
        PARSER_AUTO = "auto",
        PARSER_JSON = "jsonlog",
        PARSER_OPENTELEMETRY = "opentelemetry",
        PARSER_PROMETHEUS = "prometheus",
    }

    private Config conf;

    this(Config conf)
    {
        this.conf = conf;
    }

    public LogParser[] builder() @safe
    {
        LogParser[] logs;

        if(this.conf.parserType == PARSER_AUTO) {
            logs ~= new OpenTelemetry();
            logs ~= new JsonLogParser();
            logs ~= new Prometheus();

            return logs;
        }

        if(this.conf.parserType == PARSER_JSON) {
            logs ~= [new JsonLogParser()];

            return logs;
        }
        

        if(this.conf.parserType == PARSER_OPENTELEMETRY) {
            logs ~= [new OpenTelemetry()];

            return logs;
        }

        if(this.conf.parserType == PARSER_PROMETHEUS) {
            logs ~= [new Prometheus()];

            return logs;
        }

        throw new BuildParsesException("Failed to build parse");
        
    }
}