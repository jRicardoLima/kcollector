module kcollector.exporters.build_sink;
import kcollector.exporters.log_sink : LogSink;
import kcollector.exporters.file_sink : FileSink;
import kcollector.exporters.memory_sink : MemorySink;
import kcollector.exporters.stdout_sink : StdoutSink;
import kcollector.core.types;
import kcollector.exceptions.build_sink_exception : BuildSinkException;


class BuildSink
{
    private enum : string
    {
        FILE = "file",
        MEMORY = "memory",
        STDOUT = "stdout",
    }

    public LogSink build(Config conf) @safe 
    {
        if(conf.sinkType == FILE) {
            return new FileSink(conf.outputPath,conf.nameFile,conf.createPath);
        }

        if(conf.sinkType == MEMORY) {
            return new MemorySink();
        }

        if(conf.sinkType == STDOUT) {
            return new StdoutSink();
        }

        throw new BuildSinkException("Sink not found for type: " ~ conf.sinkType);
    }
}