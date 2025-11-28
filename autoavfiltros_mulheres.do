use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_autoavfiltros.dta"

drop if sexo==0

save "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\autoavfiltros_mulheres.dta"

clear all

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\autoavfiltros_mulheres.dta"

svyset UPA_PNS [pweight=v0029], strata(v0024) vce(linearized) singleunit(certainty)

tab comorb2 saudavel
svy: tab comorb2 saudavel

tab catimc2 saudavel
svy: tab catimc2 saudavel

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\autoavcub_ibe2.dta"

drop if sexo==0

save "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\autoavcub_ibe2_mulher.dta"
