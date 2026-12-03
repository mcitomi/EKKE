using System.Net.Sockets;
using System.Text;

namespace cddvd_kliens;

class Program
{
    static void Main(string[] args)
    {
        TcpClient client = new TcpClient("127.0.0.1", 3030);

        StreamReader rd = new StreamReader(client.GetStream(), Encoding.UTF8);
        StreamWriter wr = new StreamWriter(client.GetStream(), Encoding.UTF8);

        while (true)
        {
            string serverResponse = rd.ReadLine();
            string[] values = serverResponse.Split('|');
        
            switch (values[0])
            {
                case "EXIT":
                    Console.WriteLine(values[1]);
                    return;

                case "ERR":
                    Console.ForegroundColor = ConsoleColor.Red;
                    Console.WriteLine(values[1]);
                    Console.ResetColor();
                    break;

                case "LISTING":
                    while (true)
                    {
                        

                        serverResponse = rd.ReadLine();

                        if(serverResponse == "END_LISTING")
                        {
                            break;
                        }
                        
                        Console.WriteLine(serverResponse);
                        
                    }
                    break;
                
                default:
                    Console.WriteLine(serverResponse);
                    break;
            }

            Console.Write("> ");
            string consoleInput = Console.ReadLine();
            wr.WriteLine(consoleInput);
            wr.Flush();
        
        }
    }
}
