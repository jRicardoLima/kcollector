module kcollector.collector.strategies.file_strategy;
import kcollector.collector.ingestion : IngestionStrategy;
import kcollector.collector.manager_collector : Collector;
import kcollector.exceptions.file_exception : FileException;
import std.stdio : File;
import std.file : exists, isFile;
import std.algorithm : filter;


class FileStrategy : IngestionStrategy
{
    private File file;

    this(string pathFile) 
    {
        if(!exists(pathFile)) {
            throw new FileException("File not found this path: "~pathFile);
        }

        if(!isFile(pathFile)) {
            throw new FileException("path: "~pathFile~" is not file");
        }

        this.file = File(pathFile,"r");
    }
    
    void run(Collector collector) @safe 
    {
       () @trusted {
           foreach (line; this.file.byLineCopy().filter!(l => l.length > 0))
           {
             auto event = collector.processLine(line);
           }
       }();
    }
}