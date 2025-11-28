# Modelo Homens

autoavfiltros_homens<-read_dta("C:/Users/auber/Desktop/PPGDE/Artigos/Artigo PNS/Dados_PNS/autoavfiltros_homens.dta")

CUB_homens_novo<-read_dta("C:/Users/auber/Desktop/PPGDE/Artigos/Artigo PNS/Dados_PNS/autoavcub_ibe2_homem.dta")


# CUB(0,0) sem shelter

modelhcub_00<-GEM(Formula(autoav~0|0|0),family="cub",data=CUB_homens_novo)
coef(modelhcub_00,digits=5) 
summary(modelhcub_00)
fitted(modelhcub_00)
makeplot(modelhcub_00)
cubvisual(modelhcub_00$ordinal,xlim=c(0,1),ylim=c(0,1),cex=0.8,main="Autoavaliação de Saúde Homem")

# CUB(0,0) shelter

modelhcubshe_00<-GEM(Formula(autoav~0|0|0),family="cub",shelter=4,data=autoavfiltros_homens)
cubshevisual(modelhcubshe_00$ordinal, shelter=4, xlim=c(0,1),ylim=c(0,1),cex=0.5,main="Autoavaliação de Saúde Homem")
summary(modelhcubshe_00, digits=6)
coef(modelhcubshe_00,digits=5)
fitted(modelhcubshe_00)
makeplot(modelhcubshe_00)


# CUB(p,q) 

modelhcub_04<-GEM(Formula(autoav~0|IDCp+IBE2p+IHAp+IEV6p|0),family="cub",data=CUB_homens_novo)
coef(modelhcub_04,digits=5) 
summary(modelhcub_04)
fitted(modelhcub_04)
makeplot(modelhcub_04)
cubvisual(modelhcub_04$ordinal,xlim=c(0,1),ylim=c(0,1),cex=0.8,main="Autoavaliação de Saúde")

modelhcub_ge<-GEM(Formula(autoav~urb+idade+ln_rendpc+grauesc|IDCp+IBE2p+IHAp+IEV6p+urb+idade+plano+imc+cintura+pressao_d+ln_rendpc+grauesc|0),family="cub",data=CUB_homens_novo)
summary(modelhcub_ge,digits=5) 
fitted(modelhcub_ge)
makeplot(modelhcub_ge)
cubvisual(modelhcub_ge$ordinal,xlim=c(0,1),ylim=c(0,1),cex=0.8,main="Autoavaliação de Saúde")

# CUB(p,q) shelter

modelhcubshe_ge<-GEM(Formula(autoav~urb+idade+ln_rendpc+grauesc|IDCp+IBE2p+IHAp+IEV6p+urb+idade+plano+imc+cintura+pressao_d+ln_rendpc+grauesc|0),family="cub",shelter=4,data=CUB_homens_novo)
coef(modelhcubshe_ge,digits=5) 
summary(modelhcubshe_ge)
fitted(modelhcubshe_ge)
makeplot(modelhcubshe_ge)
cubshevisual(modelhcubshe_ge$ordinal,xlim=c(0,1),ylim=c(0,1),cex=0.8,main="Autoavaliação de Saúde")


modelhcub_piexerc<-GEM(Formula(autoav~freqexerc2|IDCp+IBEp+IHAp+IEV6p+urb+idade+plano+imc+cintura+pressao_d+ln_rendpc+grauesc|0),family="cub",data=autoavfiltros_homens)
summary(modelhcub_piexerc,digits=5) 
fitted(modelhcub_ge)
makeplot(modelhcub_ge)
cubvisual(modelhcub_ge$ordinal,xlim=c(0,1),ylim=c(0,1),cex=0.8,main="Autoavaliação de Saúde")

modelhcub_piexerc<-GEM(Formula(autoav~freqexerc2|IDCp+IBEp+IHAp+IEV6p+urb+idade+plano+imc+cintura+pressao_d+ln_rendpc+grauesc|0),family="cub",data=autoavfiltros_homens)
summary(modelhcub_piexerc,digits=5) 
fitted(modelhcub_ge)
makeplot(modelhcub_ge)
cubvisual(modelhcub_ge$ordinal,xlim=c(0,1),ylim=c(0,1),cex=0.8,main="Autoavaliação de Saúde")


modelhcub_csi<-GEM(Formula(autoav~0|IDCp+IBE2p+IHAp+IEV6p+urb+idade+plano+imc+cintura+pressao_d+ln_rendpc+grauesc|0),family="cub",data=CUB_homens_novo)
summary(modelhcub_csi,digits=5) 
fitted(modelhcub_ge)
makeplot(modelhcub_ge)
cubvisual(modelhcub_ge$ordinal,xlim=c(0,1),ylim=c(0,1),cex=0.8,main="Autoavaliação de Saúde")

# CUB (0,12) 25 a 65 anos

cubhomens_25a56<-read_dta("C:/Users/auber/Desktop/PPGDE/Artigos/Artigo PNS/Dados_PNS/autoavcub_ibe2_homem_etaria.dta")

modelhcub_25a65<-GEM(Formula(autoav~0|IDCp+IBE2p+IHAp+IEV6p+urb+idade+plano+imc+cintura+pressao_d+ln_rendpc+grauesc|0),family="cub",data=cubhomens_25a56)
coef(modelhcub_25a65,digits=5)
summary(modelhcub_25a65)
fitted(modelmcubshe_ge)
makeplot(modelmcubshe_ge)
cubshevisual(modelmcubshe_ge$ordinal,xlim=c(0,1),ylim=c(0,1),cex=0.8,main="Autoavaliação de Saúde")

