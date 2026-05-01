module kcollector.collector.strategies.stdin_strategy;
import kcollector.collector.ingestion : IngestionStrategy;
import kcollector.collector.manager_collector : Collector;
import std.stdio : stdin;
import std.algorithm : filter;


class StdinStrategy : IngestionStrategy
{
    void run(Collector collector) @safe 
    {
       () @trusted {
           foreach (line; stdin.byLineCopy().filter!(l => l.length > 0))
           {
             auto event = collector.processLine(line);
           }
       }(); 
        
    }
}