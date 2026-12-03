using System.Net.Sockets;
using System.Text;

namespace cddvd_szerver;

class ClientHandler
{
    StreamReader rd;
    StreamWriter wr;
    public ClientHandler(TcpClient client)
    {
        rd = new StreamReader(client.GetStream(), Encoding.UTF8);
        wr = new StreamWriter(client.GetStream(), Encoding.UTF8);

        wr.WriteLine("Üdv a szerveren!");
        wr.Flush();
    }

    public void ClientStart()
    {
        string user = null;
        while (true)
        {
            try
            {
                string clientMessage = rd.ReadLine();
                string[] values = clientMessage.Split('|');

                switch (values[0])
                {
                    case "BYE":
                        wr.WriteLine("EXIT|Bye!");
                        wr.Flush();
                        Console.WriteLine("Egy kliens kilépett!");
                        if (user is not null)
                        {
                            Program.onlineUsers.Remove(user);
                        }
                        return;

                    case "HELP":
                        wr.WriteLine("LISTING");
                        wr.WriteLine("HELP - Szerver parancsok listázása");
                        wr.WriteLine("BYE - Kilépés a szerverről");
                        wr.WriteLine("LOGIN - Bejelentkezés, használata: LOGIN|username|password");
                        wr.WriteLine("LOGOUT - Kijelentkezés belépett felhasználóból");

                        wr.WriteLine("END_LISTING");
                        break;

                    case "LOGIN":
                        StreamReader sr = new StreamReader("userek.txt");

                        while (!sr.EndOfStream)
                        {
                            string[] userValues = sr.ReadLine().Split('|');

                            if (userValues[0] == values[1] && userValues[1] == values[2])
                            {
                                user = userValues[0];
                                wr.WriteLine("Sikeres bejelentkezés!");
                                Program.onlineUsers.Add(user);
                                sr.Close();
                                break;
                            }
                        }

                        if (user is null)
                        {
                            wr.WriteLine("Hibás felhasznalonev vagy jelszo!");
                        }
                        break;

                    case "LOGOUT":
                        if (user is null)
                        {
                            wr.WriteLine("Ön nincs bejelentkezve!");
                            break;
                        }
                        Program.onlineUsers.Remove(user);
                        user = null;
                        wr.WriteLine("Sikeresen kijelentkezve");
                        break;

                    case "ONLINEUSERLIST":
                        if (Program.onlineUsers.Count == 0)
                        {
                            wr.WriteLine("Nincsenek bejelentkezett felhasználók!");
                            break;
                        }

                        wr.WriteLine("LISTING");
                        foreach (string username in Program.onlineUsers)
                        {
                            wr.WriteLine(username);
                        }

                        wr.WriteLine("END_LISTING");
                        break;

                    default:
                        wr.WriteLine("Ismeretlen parancs!");
                        break;
                }


                wr.Flush();
            }
            // catch (IOException ioe)
            // {
            //     Console.WriteLine($"Egy klienssel megszakadt a kapcsolat! {ioe.Message}");
            //     return;
            // }
            catch (Exception e)
            {
                try
                {
                    wr.WriteLine($"ERR|{e.Message}");
                    wr.Flush();
                }
                catch (Exception)
                {
                    Console.WriteLine("Egy kliens szabálytalanul kilépett!!!");

                    if (user is not null)
                    {
                        Program.onlineUsers.Remove(user);
                    }
                    
                    return;
                }

            }
        }
    }
}