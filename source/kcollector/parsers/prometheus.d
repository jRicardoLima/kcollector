module kcollector.parsers.prometheus;
import kcollector.pipeline.parser;
import kcollector.core.types;
import kcollector.util.serde;
import std.string : strip, split;

class Prometheus : LogParser 
{
    public override pure bool canParse(string line) @safe 
    {
        auto trimmed = line.strip();

        if(trimmed.length == 0) {
            return false;
        }

        if(trimmed[0] == '#') {
            auto tokens = trimmed.split(" ");

            if(tokens.length >= 2 && (tokens[1] == "HELP" || tokens[1] == "TYPE")) {
                return true;
            }
            return false;   
        }
        return false;
    }

    public override LogEvent parse(string line) @safe 
    {
        LogEvent event;

        event.raw = line;
        event.source = "prometheus";
       
        auto trimmed = line.strip();

        if(trimmed.length == 0) {
            return event;
        }

        event.message = trimmed;
        event.level = LogLevel.info;
        event.timestampUnixMs = parseTimeStamp();

        return event;


    }
}