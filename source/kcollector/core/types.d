module kcollector.core.types;
import std.json : JSONValue;
import std.string : format;

enum LogLevel {
    trace,
    debugg,
    info,
    warn,
    error,
    fatal    
}

enum LogSourceType {
    unknown,
    stdin,
    file,
    http,
    tcp,
    cri,
    nginx,
    apache,
    kubernetes,
    opentelemetry
}

struct KubernetesMetadata {
    string namespaceName;
    string podName;
    string containerName;
    string nodeName;
    string serviceAccount;
}

struct LogEvent {
    string id;
    LogSourceType sourceType;
    LogLevel level;
    string source;
    string message;
    string raw;
    long timestampUnixMs;
    KubernetesMetadata k8s;
    string[string] labels;
    JSONValue othersEvent;

    string toString() const 
    {
        return format("ID: %s - souce: %s - message: %s - Timestamp: %d - Raw:  %s",id, source, message, timestampUnixMs, raw);
    }
}

struct Config {
    string parserType;
    string sinkType;
    string tcpHost;
    uint tcpPort;
    string outputPath;
    string nameFile;
    bool createPath;
}