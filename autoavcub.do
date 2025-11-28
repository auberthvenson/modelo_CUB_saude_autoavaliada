use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_autoavfiltros.dta"

keep urb uf regiao SE SU NE NO CO DF autoav saudavel kg alt cintura imc catimc catimc2 imcquad sexo branco idade idoso crian plano grauesc comorb comorb2 rend_pc ln_rendpc etaria IDC IDCp IBE IBEp IBE2 IBE2p IHA IHAp IEV6 IEV6p pressao_s pressao_d quintrendpc

save "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\autoavcub.dta"

save "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\autoavcub_ibe2.dta"

clear all 

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\autoavcub.dta"

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\autoavcub_ibe2.dta"
 
clear all

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_autoavfiltros.dta"

tab p07001
tab p07002
tab p07003
tab p071
tab p047

reg IEV6p p07001 p07002 p07003 p071 p047

logit saudavel p07001 p07002 p07003 p071 p047

ologit autoav p07001 p07002 p07003 p071 p047

gen some_riskinfo=1 if p07001==1 | p07002==1 | p07003==1 | p071==1 | p047==1
replace some_riskinfo=0 if some_riskinfo==.

keep urb uf regiao SE SU NE NO CO DF autoav saudavel kg alt cintura imc catimc catimc2 imcquad sexo branco idade idoso crian plano grauesc comorb comorb2 rend_pc ln_rendpc etaria IDC IDCp IBE IBEp IBE2 IBE2p IHA IHAp IEV6 IEV6p pressao_s pressao_d quintrendpc p07001 p07002 p07003 p071 p047 some_riskinfo

save "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\autoavcub_inforisk.dta"


clear all
