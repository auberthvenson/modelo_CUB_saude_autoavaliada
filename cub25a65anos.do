* Homens entre 25 e 65 anos *

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\autoavfiltros_homens.dta"

drop if etaria==1 | etaria==7 | etaria==8

save "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\cubhomens_etariaintermedias.dta"

clear all

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\cubhomens_etariaintermedias.dta"

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\autoavcub_ibe2_homem.dta"

drop if etaria==1 | etaria==7 | etaria==8

save "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\autoavcub_ibe2_homem_etaria.dta"

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\autoavcub_ibe2_homem_etaria.dta"


* Mulheres entre 25 e 65 anos *

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\autoavfiltros_mulheres.dta"

drop if etaria==1 | etaria==7 | etaria==8

save "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\cubmulheres_etariaintermedias.dta"

clear all

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\cubmulheres_etariaintermedias.dta"

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\autoavcub_ibe2_mulher.dta"

drop if etaria==1 | etaria==7 | etaria==8

save "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\autoavcub_ibe2_mulher_etaria.dta"

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\autoavcub_ibe2_mulher_etaria.dta"
