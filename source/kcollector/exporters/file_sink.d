module kcollector.exporters.file_sink;
import kcollector.exporters.log_sink : LogSink;
import kcollector.core.types : LogEvent;
import kcollector.exceptions.file_exception : FileException;
import std.stdio : File, writeln;
import std.file : exists, mkdir;
import std.conv : to;

class FileSink : LogSink 
{
    const string pathOutput;
    const string nameFile;
    const bool createPathIfNotExists;

    this(string pathOutput,string nameFile, bool createPathIfNotExists = false) @safe
    {
        this.pathOutput = pathOutput;
        this.nameFile = nameFile;
        this.createPathIfNotExists = createPathIfNotExists;
    }

    public override void write(LogEvent log) @safe  
    {
        this.managerPath(log);
    }

    private void managerPath(const(LogEvent) event) @trusted
    {
        if(!exists(this.pathOutput)) {

            if(!this.createPathIfNotExists) {
                throw new FileException("File not found exception");
            }

            this.pathOutput.mkdir;
        }

        File file = File(this.pathOutput~"/"~this.nameFile,"a");

        scope(exit) {
            file.close();
        }

       
        file.writeln(to!string(event));

    }

}