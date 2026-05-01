module test.collector.file_strategy_test;
import std.exception : assertThrown;
import kcollector.exceptions.file_exception : FileException;
import kcollector.exceptions.parse_not_found : ParseNotFoundException;
import std.exception : collectException;
import kcollector.collector.manager_collector : Collector;
import kcollector.collector.strategies.file_strategy : FileStrategy;
import kcollector.parsers.jsonlog : JsonLogParser;



unittest
{
    Collector collector = new Collector([new JsonLogParser()]);

    FileStrategy fileStrategy = new FileStrategy("test/test_files/logs_valid.jsonl");

    fileStrategy.run(collector);

    assert(true,"O valor esperado era true para o arquivo logs_valid.jsonl");
}

unittest
{
    Collector collector = new Collector([new JsonLogParser()]);

    assertThrown!FileException(
        new FileStrategy("test/test_files/ssasdasasd.jsonl")
    );
}

unittest
{
     Collector collector = new Collector([new JsonLogParser()]);

    assertThrown!FileException(
        new FileStrategy("test/test_files")
    );
}

unittest
{
     Collector collector = new Collector([new JsonLogParser()]);

    FileStrategy fileStrategy = new FileStrategy("test/test_files/logs_with_empty_lines.jsonl");

    fileStrategy.run(collector);

    assert(true,"O valor esperado era true para o arquivo logs_with_empty_lines.jsonl");
}

unittest
{
     Collector collector = new Collector([new JsonLogParser()]);

    FileStrategy fileStrategy = new FileStrategy("test/test_files/logs_invalid_line.jsonl");

    assertThrown!ParseNotFoundException(
        fileStrategy.run(collector)
    );
}