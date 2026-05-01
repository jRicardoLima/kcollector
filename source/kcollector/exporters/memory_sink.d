module kcollector.exporters.memory_sink;
import kcollector.exporters.log_sink : LogSink;
import kcollector.core.types : LogEvent;

class MemorySink : LogSink 
{
    private LogEvent[] log;
    public override void write(LogEvent log) @safe 
    {
        this.setLog(log);
    }

    private void setLog(LogEvent log)  @safe
    {
        this.log ~= log;
    }

    public LogEvent[] getLog() @safe 
    {
        return this.log.dup;
    } 
}

