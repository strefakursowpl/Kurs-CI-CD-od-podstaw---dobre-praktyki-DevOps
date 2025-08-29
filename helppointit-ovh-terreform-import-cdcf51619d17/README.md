# import-ovh-terreform
This repository contain code to get Zone ID from ovh and generate tf file for import domain to terraform state.
This is for existing zones in OVH without terraform configuration.

## Requirements
1. python3 - (json, ovh, os, fileinput). 
2. bash(>=5.1v) - tested on this version on bash. 

## How to use.

### Export Variable

Set five variables `OVH_ZONE`, `OVH_CONSUMER_KEY`, `OVH_APPLICATION_SECRET`, `OVH_APPLICATION_KEY`, `OVH_ENDPOINT` contain api key for OVH API. Read only permissions needed.

```bash
export OVH_ZONE="example.com"
export OVH_CONSUMER_KEY='xxxxxxxxxxx'
export OVH_APPLICATION_SECRET='xxxxx'
export OVH_APPLICATION_KEY='xxxxxxxx'
export OVH_ENDPOINT='ovh-eu'
```

Fill `00_zones` file with your domain - laste line need to by empty.

### Run scripts

First run `python3 ./00_get_zones.py` to grep all zone from your OVH account. This create 00_zones file with your all zone in ovh.

Then run `./00_generate_tf.sh` bash script to generate tf configuration file for all zones entries. 

(This runs python script `python3 00_config_tf.py` for generate configuration file for each zone in separate file. This script `00_import_tf_state.sh` run terraform import command based on previously generated files `your-zone.com.tf` and `your-zone.com.ids` )

If you do not want to start the import, comment out the line below in file `./00_generate_tf.sh`

```bash
./00_import_tf_state.sh "$OVH_ZONE"
```

### Run Terreform
After import run:
```bash
terreform init
terreform plan
terreform apply
```

## Potrzebujesz wsparcia masz pytania zapraszam do grupy:
- [Discord](http://discord.helppointit.cloud) (http://discord.helppointit.cloud)
- [Grupa Facebook](http://facebook.helppointit.cloud) (http://facebook.helppointit.cloud)

## Szukasz innych szkoleń?

Zapraszam na naszą platformę [Szkolenia Cloud](https://szkolenia.cloud) Znajdziesz tu różnego rodzaju szkolenia.

## Teraform
Jest to kurs z podstaw terraform - nauczysz sie i poznasz narzedzie terraform na praktycznych przykładach. [Link do kursu](https://szkolenia.cloud/product/terraform-podstawy/)
[![Kurs Terraform](https://cdn.idealms.net/5061/edd/MiniaturaKursuTerraformPodstawy.png)](https://szkolenia.cloud/product/terraform-podstawy/)

## Docker
Kurs na temat konteneryzacji - praktyczne przykłady, konfiguracja środowiska produkcyjnego. [Link do kursu](https://dockerakademia.pl/)
[![Kurs Docker](https://cdn.idealms.net/5061/333991.jpg)](https://dockerakademia.pl/)

## Inne materiały do których warto zajrzeć:
W kursie jest poruszanych kilka tematów - które oczywiście nie mogły być rozwiniete szczegołowo, zatem jeżeli chcesz pogłebić wiedzę z danego tematu zapraszam do odpowiednich kursów:

1. Kurs z tematyki [Ansible](https://strefakursow.pl/kursy/programowanie/kurs_ansible_-_automatyzacja_zadan_w_praktyce.html?ref=52966)  

2. Temat związany z konteneryzacją poziom zaawansowny - [Kurs Docker](https://strefakursow.pl/kursy/programowanie/kurs_docker_dla_zaawansowanych.html?ref=52966)

3. Teamty sieciowe w systemach linux - [Kurs Konfiguracji sieci](https://strefakursow.pl/kursy/it_i_oprogramowanie/kurs_podstawy_networkingu_oraz_konfiguracji_sieci_w_linux.html?ref=52966)

4. Rozwiniecie tematu konfiguracji [Nginx](https://strefakursow.pl/kursy/it_i_oprogramowanie/kurs_nginx_-_wydajne_serwery_od_podstaw.html?ref=52966)

5. Tematyka związana z Systemem Kontroli Wersji - [Git poziom zaawansowany](https://strefakursow.pl/kursy/programowanie/kurs_git_dla_zaawansowanych.html?ref=52966)

6. System Kontroli Wersji - [Kurs Git dla poczatkujących](https://strefakursow.pl/kursy/programowanie/kurs_git_dla_poczatkujacych.html?ref=52966)

7. Jezeli sprawia Ci poruszanie się po edytorze vim zapraszam do [Kursu Vim podstawy](https://strefakursow.pl/kursy/programowanie/kurs_vim_-_techniki_pracy.html?ref=52966)

8. Administracja Serwerem [Linux - Kurs dla średniozaawansowanych](https://strefakursow.pl/kursy/it_i_oprogramowanie/administracja_serwerem_linux.html?ref=52966)

9. Administracja Serwerem [Linux - Kurs dla zaawansowanych](https://strefakursow.pl/kursy/it_i_oprogramowanie/zaawansowana_administracja_systemem_linux.html?ref=52966)

10. Kurs [Linux dla osób poczatkujących](https://strefakursow.pl/kursy/it_i_oprogramowanie/kurs_linux_dla_poczatkujacych.html?ref=52966)

11. Trochę o automatyzacji z wykorzystaniem Bash - [Kurs o skryptach i automatyzacji w Bash](https://strefakursow.pl/kursy/programowanie/kurs_bash_-_skrypty_i_automatyzacja.html?ref=52966)