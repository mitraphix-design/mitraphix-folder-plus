using System;
using System.IO;
using System.IO.Pipes;
using System.Threading;
using System.Windows.Forms;

namespace FolderPlus
{
    static class Program
    {
        static Mutex appMutex = null;
        const string PipeName = "MitraphixFolderPlus_Pipe";

        [STAThread]
        static void Main(string[] args)
        {
            try
            {
                // Force working directory lock for stability
                Directory.SetCurrentDirectory(AppDomain.CurrentDomain.BaseDirectory);

                Application.EnableVisualStyles();
                Application.SetCompatibleTextRenderingDefault(false);

                bool isNewPlus = false;
                foreach (string arg in args)
                {
                    string cleanArg = arg.ToLower().Trim('\"', ' ', '\'');
                    if (cleanArg == "-installcontext")
                    {
                        Form1.ManageContextMenu(true);
                        return;
                    }
                    else if (cleanArg == "-uninstallcontext")
                    {
                        Form1.ManageContextMenu(false);
                        return;
                    }
                    else if (cleanArg == "-newplus")
                    {
                        isNewPlus = true;
                    }
                }

                bool createdNew;
                appMutex = new Mutex(true, "MitraphixFolderPlus_SingleInstance_Mutex", out createdNew);
                if (!createdNew)
                {
                    // App is already running. Send args to the existing instance.
                    try
                    {
                        using (NamedPipeClientStream pipeClient = new NamedPipeClientStream(".", PipeName, PipeDirection.Out))
                        {
                            pipeClient.Connect(1000);
                            using (StreamWriter writer = new StreamWriter(pipeClient))
                            {
                                // Join all arguments into a single line delimited by a special character (e.g. '|')
                                writer.WriteLine(string.Join("|", Environment.GetCommandLineArgs()));
                            }
                        }
                    }
                    catch { }
                    return;
                }

                Application.Run(new Form1(isNewPlus));
            }
            catch (Exception ex)
            {
                MessageBox.Show("Core System Error:\n" + ex.Message, "Mitraphix Fatal Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }
    }
}