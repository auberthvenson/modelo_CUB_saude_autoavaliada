/* Amostra só com individuos lembravam o peso no passado(houve variacao no IMC) */

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_decil.dta"

drop if varimc==.

save "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_varimc.dta"

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_varimc.dta"

/* individuo "engordou"; =1 se aumento o imc ao longo do tempo (variação positiva) */

gen gimc=1 if varimc>0
replace gimc=0 if varimc<=0

/* Interação entre aumento de IMC e comportamentos de saude (IHA e IEV) */

gen gimcIHA=gimc*IHA

gen gimcIEV=gimc*IEV2

/* 1 - Modelo incluindo a variavel contínua variação do IMC  (esse modelo não inclui imc atual) */

logit saudavel IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc varimc DF SU NE NO CO, vce(robust)

ologit autoav IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc varimc DF SU NE NO CO, vce(robust) 

brant

gologit2 autoav IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc varimc imcfinal DF SU NE NO CO, vce(robust) 

/* 2 - modelo incluindo variável dummy "engordou" e suas interações com IHA e IEV (modelo inclui imc atual também) */ 

logit saudavel IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc imcfinal gimc gimcIHA gimcIEV DF SU NE NO CO, vce(robust)

ologit autoav IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc imcfinal gimc gimcIHA gimcIEV DF SU NE NO CO, vce(robust) 

brant

gologit2 autoav IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc imcfinal gimc gimcIHA gimcIEV DF SU NE NO CO, vce(robust) 

save, replace
