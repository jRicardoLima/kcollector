module kcollector.parsers.jsonlog;
import std.json : parseJSON, JSONValue, JSONType;
import kcollector.core.types;
import kcollector.pipeline.parser;
import kcollector.util.serde;
import std.uni : toLower;

class JsonLogParser: LogParser 
{
    public override pure bool canParse(string line) @safe 
    {
        return line.length > 0 && line[0] == '{';
    }

    public override LogEvent parse(string line) @safe 
    {
        
       JSONValue jsonParsed = parseJSON(line);

       LogEvent event;

       event.raw = line;
       event.source = "json";

       if(const(JSONValue)* level = "level" in jsonParsed) {
           
           if(level.type() == JSONType.string) {
              event.level = level.str.toLower.parseLevel();
           } else {
             event.level = parseLevel("");
           }
       } else {
         event.level = parseLevel("");
       }
       
       if(const(JSONValue)* message = "message" in jsonParsed) {

            if(message.type() == JSONType.string){
                event.message = message.str;
            } else {
                event.message = "";
            }        
       } else {
         event.message = "";
       }

       if(const(JSONValue)* dateTime = "dateTime" in jsonParsed) {

            if(dateTime.type() == JSONType.string) {
                event.timestampUnixMs = dateTime.str.parseTimeStamp();
            } else {
                event.timestampUnixMs = parseTimeStamp();
            }
       } else {
         event.timestampUnixMs = parseTimeStamp();
       }

       return event;

    }
}