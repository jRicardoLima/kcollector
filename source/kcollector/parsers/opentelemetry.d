module kcollector.parsers.opentelemetry;
import kcollector.pipeline.parser;
import kcollector.core.types;
import kcollector.util.serde;
import std.json : parseJSON, JSONValue, JSONType;
import std.string : toLower;
import std.algorithm : canFind;

class OpenTelemetry : LogParser 
{

    public override pure bool canParse(string line) @safe 
    {
        immutable(string[]) mandatoryFields = [
            "Timestamp",
            "ObservedTimestamp",
            "TraceId",
            "SpanId",
            "TraceFlags",
            "SeverityText",
            "SeverityNumber",
            "Body",
            "Resource",
            "InstrumentationScope",
            "Attributes"
        ];

        int occurrences = 0;

        if(line.length > 0 && line[0] == '{') {
            JSONValue dataLine = parseJSON(line);

            string[] keysNormalized = this.normalizeKeys(dataLine);

            foreach (field; mandatoryFields)
            {
                if(keysNormalized.canFind(field.toLower())) {
                    occurrences++;
                }
            }

            if(occurrences > 4) {
                return true;
            }
            return false;
        }

        return false;
    }


    public override LogEvent parse(string line) @safe 
    {
        JSONValue dataLine = parseJSON(line);

        LogEvent event;

        event.raw = line;
        event.source = "OpenTelemetry";

        if(const(JSONValue)* bodyy = "Body" in dataLine) {

            if(bodyy.type() == JSONType.string) {
                event.message = bodyy.str;
            } else {
                event.message = "";
            }

        } else {
            event.message = "";
        }

        if(const(JSONValue)* severityNumber = "SeverityNumber" in dataLine) {

            if(severityNumber.type() == JSONType.integer) {
                event.level = severityNumber.integer.parseLevel();
            } else {
                event.level = parseLevel("");
            }
        } else {
            event.level = parseLevel("");
        }

        if(const(JSONValue)* observedTimestamp = "ObservedTimestamp" in dataLine) {

            () @trusted {
               if(observedTimestamp.type() == JSONType.integer) {
    
                  event.timestampUnixMs = observedTimestamp.integer / 1_000_000_000;    
                } else {
    
                  event.timestampUnixMs = parseTimeStamp();
                }
            }();

            
        } else {
            event.timestampUnixMs = parseTimeStamp();
        }

        return event;
    }

    private pure string[] normalizeKeys(JSONValue data) @safe
    {
        string[] newData;

        () @trusted {
            foreach (key, value; data.object)
            {
               newData ~= key.toLower();
            }
        }();

        return newData;
    }
}