module kcollector.collector.manager_collector;
import kcollector.core.types;
import kcollector.pipeline.parser : LogParser;
import kcollector.collector.ingestion : IngestionStrategy ;
import kcollector.exceptions.parse_not_found;
import kcollector.pipeline.normalize : normalize;

class Collector 
{
    private LogParser[] parsers;

    this(LogParser[] parsers) 
    {
        this.parsers = parsers;
    }

    void run(IngestionStrategy strategy) 
    {
        strategy.run(this);
    }

    LogEvent processLine(string line) 
    {

        LogEvent parseResult;

        bool parseExists = false;

        foreach (LogParser parse; parsers)
        {
            if(parse.canParse(line)) {
                parseResult = parse.parse(line);

                parseExists = true;

                break;
            }   
        }

        if(!parseExists) {

            throw new ParseNotFoundException("Parse not found for this data");
        }

        return normalize(parseResult);
    }
}