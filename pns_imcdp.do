/* Excluindo categorias de maior e menor contribuicao de indice */

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_decil.dta"

gen imcdp=1 if imcfinal<21.400608
replace imcdp=2 if imcfinal>=21.400608 & imcfinal<=31.482032
replace imcdp=3 if imcfinal>=31.482032

save "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_imcdp.dta"

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_imcdp.dta"

/* Indivíduos 1 dp abaixo IMC */

keep if imcdp==1

save "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_imcdp1.dta"

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_imcdp1.dta"

/* Indivíduos 1 dp acima IMC */

keep if imcdp==3

save "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_imcdp3.dta"

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_imcdp3.dta"

/* Indivíduos entre 1p abaixo e acima IMC */

keep if imcdp==2

save "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_imcdp2.dta"

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_imcdp2.dta"

/* Regressoes */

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

