module kcollector.pipeline.normalize;
import kcollector.core.types;
import std.uuid;

LogEvent normalize(LogEvent event) @safe 
{
    
    LogEvent newEvent = event;

    if(event.message == "") {
        newEvent.message = "unknown";
    }

    if(event.id == "") {
        newEvent.id = randomUUID().toString();
    }

    return newEvent;


}