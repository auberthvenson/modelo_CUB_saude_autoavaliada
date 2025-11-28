/* Ensaio Final - Comportamento de Risco e Razões para busca de atendimento de saúde. */

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_decil.dta"

/* Uso de cinto de segurança */

gen cinto_bfr=o004
replace cinto_bfr=0 if o003==5

gen cinto_btr=o005
replace cinto_btr=0 if o003==5

save "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_risco.dta"

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_risco.dta"

svyset UPA_PNS [pweight=v0029], strata(v0024) vce(linearized) singleunit(certainty)

/* Buscou atendimento de saúde nas ultimas 2 semanas */

gen atendimento=1 if j014==1
replace atendimento=0 if j014==2

/* Motivo para ter buscado */

gen motivo_b=j015

/* Motivo para não ter buscado */

gen motivo_nb=j036


/* Consumo de alcool */

gen freqalcool2=freqalcool if freqalcool==1 | freqalcool==2 | freqalcool==3
replace freqalcool2=0 if p027==1 | p027==2 | freqalcool==0

/* Exercício Físico */

gen freqexerc2=freqexerc if freqexerc==1 | freqexerc==2 | freqexerc==3
replace freqexerc2=0 if p034==2 | freqexerc==0

save, replace
