module kcollector.collector.strategies.tcp_socket_strategy;
import kcollector.collector.ingestion : IngestionStrategy;
import kcollector.collector.manager_collector : Collector;
import std.socket : TcpSocket, Socket, InternetAddress, 
SocketShutdown, SocketOption, SocketOptionLevel;
import std.datetime : seconds;
import std.string;

class TCPSocketStrategy : IngestionStrategy 
{
    private string host;
    private ushort port;

    this(string host, ushort port) 
    {
        this.host = host;
        this.port = port;
    }

    void run(Collector collector) @safe 
    {
        () @trusted {
            Socket server = new TcpSocket();

            scope(failure) {
                  if(server.isAlive) {
                     server.shutdown(SocketShutdown.BOTH);
                     server.close();
                  }  
                  
            }
            server.bind(new InternetAddress(this.host,this.port));

            server.listen(10);

            while(true) {
                
              auto clientAccepted = server.accept();

              scope(exit) {
                if(clientAccepted.isAlive) {
                    clientAccepted.shutdown(SocketShutdown.BOTH);
                    clientAccepted.close();
                }
              }

              clientAccepted.setOption(
                SocketOptionLevel.SOCKET,
                SocketOption.RCVTIMEO,
                10.seconds
              );

              string pendingData;

              ubyte[1024] buffer;

              loopReceive: while(true) {

                auto received = clientAccepted.receive(buffer[]);

                if(received == 0) {
                    break loopReceive;
                }

                pendingData ~= cast(string) buffer[0 .. received];

                loopReadLine: while(true) {
                    auto position = pendingData.indexOf("\n");

                    if(position == -1) {
                       break loopReadLine;
                    }

                    auto line = pendingData[0 .. position];

                    pendingData = pendingData[position + 1 .. $];

                    if(line.length > 0 ) {
                       collector.processLine(line);
                    }

                }

              }


              if(pendingData.length > 0) {
                  collector.processLine(pendingData);
              }  
            }  
        }();
    }
}