module kcollector.exporters.stdout_sink;
import kcollector.exporters.log_sink : LogSink;
import kcollector.core.types : LogEvent;
import std.stdio : writeln;


class StdoutSink : LogSink 
{
    public override void write(LogEvent event) @safe 
    {
        () @trusted {
            writeln(event);
        }();
    }
}