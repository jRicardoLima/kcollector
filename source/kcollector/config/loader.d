module kcollector.config.loader;
import kcollector.exceptions.file_exception : FileException;
import kcollector.core.types;
import std.stdio : File;
import std.file : exists, isFile;
import std.algorithm : filter;
import std.string : strip, startsWith, indexOf;
import std.process : environment;
import std.conv : to;

class LoaderConfig 
{
    private string pathEnv;

    this(string pathEnv) 
    {
        this.pathEnv = pathEnv;
    }


    public Config loadWithConfig() @trusted 
    {
        return this.loadDotEnv();
    }

    public void load() @trusted 
    {
        this.loadDotEnv();
    }

    // public environment load() @safe 
    // {
    //     return environment[this.pathEnv];
    // }

    private Config loadDotEnv() @safe 
    { 
       () @trusted {
           if(!exists(this.pathEnv)) {
              throw new FileException("File .env not found");
           }

           if(!isFile(this.pathEnv)) {
              throw new FileException("File "~this.pathEnv~" not file");
           }
       }();

        auto fileDotEnv = File(this.pathEnv,"r");

        Config conf;

        () @trusted {
            foreach (item; fileDotEnv.byLineCopy().filter!(line => line.length > 0).filter!(line => !line.startsWith("#")))
            {
              auto line = item.strip();

              size_t position = line.indexOf("=");

              auto key = line[0 .. position];
              auto value = line[position+1 .. $];

              environment[key] = value;

              if(key == "PARSER_TYPE") {
                 conf.parserType = value;     
              }

              if(key == "SINK_TYPE"){
                 conf.sinkType = value;
              }

              if(key == "TCP_HOST") {
                 conf.tcpHost = value;
              }

              if(key == "TCP_PORT") {
                 conf.tcpPort = value.to!uint;
              }

              if(key == "OUTPUT_PATH") {
                 conf.outputPath = value;    
              }

              if(key == "NAME_FILE") {
                conf.nameFile = value;
              }

              if(key == "CREATE_PATH") {
                 if(value == "") {
                     conf.createPath = false;  
                 } else {
                   conf.createPath = value.to!bool;
                 }
              }
        }
        }();

        return conf;
    }
}