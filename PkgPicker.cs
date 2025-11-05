using System.IO;
using Crestron.SimplSharp;

namespace PkgPicker
{
    public  class LcdPkgPicker
    {


        public  LcdPkgPicker()
        {
           
        }

        public string GetPkgFile(string directoryPath)
        {
            directoryPath = Path.Combine(
                global::Crestron.SimplSharp.CrestronIO.Directory.GetApplicationRootDirectory(),
                directoryPath);
            if (Directory.Exists(directoryPath))
            {
                var files = Directory.GetFiles(directoryPath);
                if (files.Length != 1)
                {
                    if (files.Length == 0)
                    {
                        ErrorLog.Notice($"No Driver File found in {directoryPath}");
                        CrestronConsole.PrintLine($"No Driver File found in {directoryPath}");
                    }
                    else
                    {
                        ErrorLog.Notice("Driver Directory Contains more than one File See Documentation");
                        CrestronConsole.PrintLine("Driver Directory Contains more than one File See Documentation");
                    }
                    
                   
                }
                else
                {
                    return  files[0];

                }
            }
            else
            {
                ErrorLog.Notice($"Driver Directory Not Found {directoryPath}");
                CrestronConsole.PrintLine($"Driver Directory Not Found {directoryPath}");
            }

            return "File Not Found";
        }
        
        
    }
}