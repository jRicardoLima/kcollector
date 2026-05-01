module test.exporters.build_sink_test;
import kcollector.exporters.build_sink : BuildSink;
import kcollector.exporters.memory_sink : MemorySink;
import kcollector.exporters.stdout_sink : StdoutSink;
import kcollector.exporters.file_sink : FileSink;
import kcollector.core.types;
import std.file : exists, readText, remove, rmdirRecurse;
import std.path : buildPath;
import std.algorithm : canFind;


unittest
{
    Config conf;
    conf.sinkType = "memory";

    auto builder = new BuildSink();
    auto sink = builder.build(conf);

    assert(sink !is null, "O sink não deveria ser null");
    assert(cast(MemorySink) sink !is null, "O sink deveria ser MemorySink");
}

unittest
{
    Config conf;
    conf.sinkType = "stdout";

    auto builder = new BuildSink();
    auto sink = builder.build(conf);

    assert(sink !is null, "O sink não deveria ser null");
    assert(cast(StdoutSink) sink !is null, "O sink deveria ser StdoutSink");
}

unittest
{
    

    auto path = "test/test_files/teste_logs";
    auto fileName = "teste.log";
    auto fullPath = buildPath(path, fileName);

    if (path.exists)
        path.rmdirRecurse();

    auto sink = new FileSink(path, fileName, true);

    LogEvent e1;
    e1.message = "linha1";
    sink.write(e1);

    LogEvent e2;
    e2.message = "linha2";
    sink.write(e2);

    auto content = readText(fullPath);

    assert(content.canFind("linha1"));
    assert(content.canFind("linha2"));
}