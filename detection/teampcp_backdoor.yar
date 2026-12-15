rule TeamPCP_Python_Backdoor 
{ 

  meta: 
      description = "YARA rule to detect the malware backdoor based on detected IOCs" 
      author = "Vihan Morakhia" 
  strings: 
      $api = "api.github.com/search/commits" 
      $covertkey = "firedalazer" 
      $python = "import requests" 
      $crypto = "RSA" 
  condition: 
      2 of ($api, $covertkey, $python, $crypto) 
}
