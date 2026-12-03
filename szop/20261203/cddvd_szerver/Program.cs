using System.Net;
using System.Net.Sockets;

namespace cddvd_szerver;

class Program
{
    static public List<string> onlineUsers = new List<string>();
    static void Main(string[] args)
    {
        string local_ip = "127.0.0.1";
        int port = 3030;

        TcpListener listener = new TcpListener(IPAddress.Parse(local_ip), port);

        listener.Start();

        Console.WriteLine("A szerver elindult!");

    
        while (true)
        {
            TcpClient client = listener.AcceptTcpClient();

            ClientHandler clientHandler = new ClientHandler(client);

            Thread t = new Thread(clientHandler.ClientStart);

            t.Start();

            Console.WriteLine("Új kliens csatlakozva");
        }
    }
}
