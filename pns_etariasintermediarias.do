/* Excluindo faixas etárias extremas */

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_decil.dta"

drop if etaria==1 | etaria==7 | etaria==8

save "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_etariaintermedias.dta"

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_etariaintermedias.dta"

/* Modelo com IEV corrigido sem as faixas etarias extremas */

logit saudavel IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust)

logit saudavel IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) or

ologit autoav IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) 

brant

gologit2 autoav IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) 


ologit autoav IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) or


gologit2 autoav IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) or


logit saudavel IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc imcfinal DF SU NE NO CO, vce(robust)

ologit autoav IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc imcfinal DF SU NE NO CO, vce(robust) 

brant

gologit2 autoav IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc imcfinal DF SU NE NO CO, vce(robust) 

logit saudavel IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc imcfinal DF SU NE NO CO, vce(robust)or

ologit autoav IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc imcfinal DF SU NE NO CO, vce(robust) or 

gologit2 autoav IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc imcfinal DF SU NE NO CO, vce(robust) or
