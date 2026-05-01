module kcollector.exporters.log_sink;
import kcollector.core.types : LogEvent;

interface LogSink 
{
    public void write(LogEvent event) @safe;
}