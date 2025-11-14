#Include "Protheus.ch"    
#Include "UPDSGACH.CH"

#define UPDVERSAO 2

//---------------------------------------------------------------------
/*/{Protheus.doc} UP0SGA31
Update para SS 017789.

@author Thiago Henrique dos Santos
@since 07/02/2012
@version P10
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDSGA16()

	Local cModulo := "SGA"
	Local bPrepar := {|| fGAB16Ini() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| fGAB16Fim() }
	

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)

Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} fGAB16Ini
³Funcao que carrega variaveis para alteracao do dicionario.

@author Thiago Henrique dos Santos
@since 07/02/2012
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fGAB16Ini()                    

Local	cUsdFil
Local	cRsvFil
Local cUsdChv
Local cRsvChv
Local cUsdNor
Local	cRsvNor
Local cNaoUsado 
Local	cNaoRsrv
Local cUsdObr
Local	cRsvObr
Local nTamFil                                   


aSX2 := {}    
aSIX := {}
aSX3 := {}   
aSX7 := {}                                                           
aHelp := {}                                                          
aSX9 := {}
aSx3Alter := {}
    


/***************************************************
// --SX2
****************************************************/
                                                                                                   
//novas tabelas
aAdd(aSX2,{"TDN",Nil,STR0456,STR0456,STR0456,"E","TDN_FILIAL+TDN_VAR"})//#"Variáveis dos Objetivos e Meta"
aAdd(aSX2,{"TDO",Nil,STR0457,STR0457,STR0457,"E","TDO_FILIAL+TDO_VAR+DTOS(TDO_DTINI)+DTOS(TDO_DTFIM)"})//"Resultados das Variáveis"
aAdd(aSX2,{"TDP",Nil,STR0458,STR0458,STR0458,"E","TDP_FILIAL+TDP_CODFOR"})//#"Fórmulas para Obj. e Metas"

//tabelas atualizadas
AADD(aSx2,{"TAA",Nil,Nil,Nil,Nil,Nil,Nil})
AADD(aSx2,{"TBK",Nil,Nil,Nil,Nil,Nil,Nil})




/***************************************************
// -- SINDEX
***************************************************/
aAdd(aSix,{"TDN","1","TDN_FILIAL+TDN_VAR",;
				STR0459,STR0459,STR0459,"S","   ","S"}) //#"Variável"

aAdd(aSix,{"TDN","2","TDN_FILIAL+TDN_DESCRI",;
				STR0050,STR0050,STR0050,"S","   ","S"}) //#"Descrição"
				
				
aAdd(aSix,{"TDO","1","TDO_FILIAL+TDO_VAR",;
				STR0459,STR0459,STR0459,"S","   "," "}) //#"Variável"
				
aAdd(aSix,{"TDP","1","TDP_FILIAL+TDP_CODFOR",;
				STR0471,STR0471,STR0471,"S","   ","S"}) //#"Fórmula"
				
				

aAdd(aSix,{"TBK","3","TBK_FILIAL+TBK_CODFOR+DTOS(TBK_DTRESU)",;
				STR0492,STR0492,STR0492,"S","   "," "}) //#"Fórmula + Data do Resultado"
				
				

                                                                          


/***************************************************
// -- SX3
***************************************************/

	/**********************
	 *ALTERAÇÃO DE CAMPOS *
	 **********************/
	 
	 aAdd(aSx3Alter,{"TAA","TAA_NOME","X3_TAMANHO",80})
	 

//-- Armazenar Chave e reserva de campos Padroes do Modulo SGA.
	DbSelectArea("SX3")
	DbSetOrder(2)
	If DbSeek("T9_FILIAL")
		cUsdFil 	:= SX3->X3_USADO
		cRsvFil	:= SX3->X3_RESERV
		nTamFil  := SX3->X3_TAMANHO
	Endif
	If DbSeek("T9_CODBEM")
		cUsdChv := SX3->X3_USADO
		cRsvChv	:= SX3->X3_RESERV
	Endif
	If DbSeek("T9_SERIE")
		cUsdNor := SX3->X3_USADO
		cRsvNor	:= SX3->X3_RESERV
	Endif
	If DbSeek("T9_PONDERA")
		cNaoUsado := SX3->X3_USADO
		cNaoRsrv  := SX3->X3_RESERV
	EndIf
	If DbSeek("T9_NOME")
		cUsdObr	:= SX3->X3_USADO
		cRsvObr	:= SX3->X3_RESERV
	Endif   
	
	
	/**********************
	 *INCLUSÃO DE CAMPOS *
	 **********************/
	 
	
	//TDN
	
	Aadd(aSX3, {"TDN","01","TDN_FILIAL","C",nTamFil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0058,STR0058,STR0058,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  //#"Filial"
	               STR0059,STR0059,STR0059,;            //Desc. Port.,Desc.Esp.,Desc.Ing. //#"Filial do Sistema"
	               "@!",;                               //Picture
	               "",;                                 //Valid
	               cUsdFil,;                            //Usado
	               " " ,;                               //Relacao
	               "",1,cRsvFil," "," ",;               //F3,Nivel,Reserv,Check,Trigger
	               "S","N"," "," "," ",;                //Propri,Browse,Visual,Context,Obrigat
	               " ",;                                //VldUser
	               " "," "," ",;                        //Box Port.,Box Esp.,Box Ing.
	               " "," "," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder
	               
	
	Aadd(aSX3, {"TDN","02","TDN_VAR","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0459,STR0459,STR0459,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  //#"Variável"
	               STR0460,STR0460,STR0460,;            //Desc. Port.,Desc.Esp.,Desc.Ing. //#"Código da Variável"
	               "@!",;                               //Picture
	               'ExistChav("TDN",M->TDN_VAR,1)',;                                 //Valid
	               cUsdChv,;                            //Usado
	               " " ,;                               //Relacao
	               "",1,cRsvChv," "," ",;               //F3,Nivel,Reserv,Check,Trigger
	               "S","S","A","R"," ",;                //Propri,Browse,Visual,Context,Obrigat
	               " ",;                                //VldUser
	               " "," "," ",;                        //Box Port.,Box Esp.,Box Ing.
	               " "," "," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder
	               
	               
	Aadd(aSX3, {"TDN","03","TDN_DESCRI","C",40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0050,STR0050,STR0050,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  //#"Descrição"
	               STR0461,STR0461,STR0461,;            //Desc. Port.,Desc.Esp.,Desc.Ing. //#"Descrição da Variável"
	               "@!",;                               //Picture
	               'ExistChav("TDN",M->TDN_DESCRI,2)',;                                 //Valid
	               cUsdObr,;                            //Usado
	               " " ,;                               //Relacao
	               "",1,cRsvObr," "," ",;               //F3,Nivel,Reserv,Check,Trigger
	               "S","S","A","R"," ",;                //Propri,Browse,Visual,Context,Obrigat
	               " ",;                                //VldUser
	               " "," "," ",;                        //Box Port.,Box Esp.,Box Ing.
	               " ","INCLUI"," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder        
	               
	Aadd(aSX3, {"TDN","04","TDN_UM","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0136,STR0136,STR0136,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  //#"Unid. Med."
	               STR0137,STR0137,STR0137,;            //Desc. Port.,Desc.Esp.,Desc.Ing. //#"Unidade de Medida"
	               "@!",;                               	//Picture
	               'ExistCpo("SAH",M->TDN_UM,1)',;                                 //Valid
	               cUsdObr,;                            //Usado
	               '' ,;                               //Relacao
	               "SAH",1,cRsvObr," "," ",;            //F3,Nivel,Reserv,Check,Trigger
	               "S","N","A","R"," ",;                //Propri,Browse,Visual,Context,Obrigat
	               " ",;                                //VldUser
	               " "," "," ",;                        //Box Port.,Box Esp.,Box Ing.
	               " "," "," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder
	               
	               
	//TDO
	
	
	Aadd(aSX3, {"TDO","01","TDO_FILIAL","C",nTamFil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0058,STR0058,STR0058,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  //#"Filial"
	               STR0059,STR0059,STR0059,;            //Desc. Port.,Desc.Esp.,Desc.Ing. //#"Filial do Sistema"
	               "@!",;                               //Picture
	               "",;                                 //Valid
	               cUsdFil,;                            //Usado
	               " " ,;                               //Relacao
	               "",1,cRsvFil," "," ",;               //F3,Nivel,Reserv,Check,Trigger
	               "S","N"," "," "," ",;                //Propri,Browse,Visual,Context,Obrigat
	               " ",;                                //VldUser
	               " "," "," ",;                        //Box Port.,Box Esp.,Box Ing.
	               " "," "," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder
	               
	               
	Aadd(aSX3, {"TDO","02","TDO_VAR","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0459,STR0459,STR0459,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  //#"Variável"
	               STR0460,STR0460,STR0460,;            //Desc. Port.,Desc.Esp.,Desc.Ing. //#"Código da Variável"
	               "@!",;                               //Picture
	               "",;                                 //Valid
	               cNaoUsado,;                            //Usado
	               " " ,;                               //Relacao
	               "",1,cNaoRsrv," "," ",;               //F3,Nivel,Reserv,Check,Trigger
	               "S","N","A","R"," ",;                //Propri,Browse,Visual,Context,Obrigat
	               " ",;                                //VldUser
	               " "," "," ",;                        //Box Port.,Box Esp.,Box Ing.
	               " "," "," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder
	               
	               
	Aadd(aSX3, {"TDO","03","TDO_DTINI","D",8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0464,STR0464,STR0464,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  //#"Data Início"
	               STR0464,STR0464,STR0464,;            //Desc. Port.,Desc.Esp.,Desc.Ing. //#"Data Início"
	               "",;                               //Picture
	               "",;                                 //Valid
	               cUsdObr,;                            //Usado
	               " " ,;                               //Relacao
	               "",1,cRsvObr," "," ",;               //F3,Nivel,Reserv,Check,Trigger
	               "S","N","A","R"," ",;                //Propri,Browse,Visual,Context,Obrigat
	               " ",;                                //VldUser
	               " "," "," ",;                        //Box Port.,Box Esp.,Box Ing.
	               " "," "," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder
	               
	Aadd(aSX3, {"TDO","04","TDO_DTFIM","D",8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0465,STR0465,STR0465,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  //#"Data Fim"
	               STR0465,STR0465,STR0465,;            //Desc. Port.,Desc.Esp.,Desc.Ing. //#"Data Fim"
	               "",;                               //Picture
	               "",;                                 //Valid
	               cUsdObr,;                            //Usado
	               " " ,;                               //Relacao
	               "",1,cRsvObr," "," ",;               //F3,Nivel,Reserv,Check,Trigger
	               "S","N","A","R"," ",;                //Propri,Browse,Visual,Context,Obrigat
	               " ",;                                //VldUser
	               " "," "," ",;                        //Box Port.,Box Esp.,Box Ing.
	               " "," "," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder
	               
	Aadd(aSX3, {"TDO","05","TDO_RESULT","N",12,3,; 		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0466,STR0466,STR0466,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  //#"Resultado"
	               STR0467,STR0467,STR0467,;            //Desc. Port.,Desc.Esp.,Desc.Ing. //#"Resultado no Período"
	               "@E 99,999,999.999",;                //Picture
	               "",;                                 //Valid
	               cUsdNor,;                            //Usado
	               " " ,;                               //Relacao
	               "",1,cRsvNor," "," ",;               //F3,Nivel,Reserv,Check,Trigger
	               "S","N","A","R"," ",;                //Propri,Browse,Visual,Context,Obrigat
	               " ",;                                //VldUser
	               " "," "," ",;                        //Box Port.,Box Esp.,Box Ing.
	               " "," "," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder
	               
	               
	//TDP
	
	Aadd(aSX3, {"TDP","01","TDP_FILIAL","C",nTamFil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0058,STR0058,STR0058,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  //#"Filial"
	               STR0059,STR0059,STR0059,;            //Desc. Port.,Desc.Esp.,Desc.Ing. //#"Filial do Sistema"
	               "@!",;                               //Picture
	               "",;                                 //Valid
	               cUsdFil,;                            //Usado
	               " " ,;                               //Relacao
	               "",1,cRsvFil," "," ",;               //F3,Nivel,Reserv,Check,Trigger
	               "S","N"," "," "," ",;                //Propri,Browse,Visual,Context,Obrigat
	               " ",;                                //VldUser
	               " "," "," ",;                        //Box Port.,Box Esp.,Box Ing.
	               " "," "," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder
	               
	Aadd(aSX3, {"TDP","02","TDP_CODFOR","C",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0471,STR0471,STR0471,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  //#"Fórmula."
	               STR0472,STR0472,STR0472,;            //Desc. Port.,Desc.Esp.,Desc.Ing. //#"Código da Fórmula"
	               "@!",;                               //Picture
	               'ExistChav("TDP",M->TDP_CODFOR,1) .AND. naovazio()',;                                 //Valid
	               cUsdChv,;                            //Usado
	               " " ,;                               //Relacao
	               "",1,cRsvChv," "," ",;               //F3,Nivel,Reserv,Check,Trigger
	               "S","S","A","R"," ",;                //Propri,Browse,Visual,Context,Obrigat
	               " ",;                                //VldUser
	               " "," "," ",;                        //Box Port.,Box Esp.,Box Ing.
	               " "," "," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder
	               
	Aadd(aSX3, {"TDP","03","TDP_DESCRI","C",40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0050,STR0050,STR0050,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  //#"Descrição"
	               STR0473,STR0473,STR0473,;            //Desc. Port.,Desc.Esp.,Desc.Ing. //#"Descrição da Fórmula"
	               "",;                               //Picture
	               "",;                                 //Valid
	               cUsdObr,;                            //Usado
	               " " ,;                               //Relacao
	               "",1,cRsvObr," "," ",;               //F3,Nivel,Reserv,Check,Trigger
	               "S","S","A","R"," ",;                //Propri,Browse,Visual,Context,Obrigat
	               " ",;                                //VldUser
	               " "," "," ",;                        //Box Port.,Box Esp.,Box Ing.
	               " "," "," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder        
	               
		Aadd(aSX3, {"TDP","04","TDP_FORMUL","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0474,STR0474,STR0474,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  //#"Chave Memo "
	               STR0474+" SYP",STR0474+" SYP",STR0474+" SYP",; //Desc. Port.,Desc.Esp.,Desc.Ing. //#"Chave Memo SYP"
	               "",;                               //Picture
	               "",;                                 //Valid
	               cNaoUsado,;                            //Usado
	               " " ,;                               //Relacao
	               "",1,cNaoRsrv," "," ",;               //F3,Nivel,Reserv,Check,Trigger
	               "S","N","A","R"," ",;                //Propri,Browse,Visual,Context,Obrigat
	               " ",;                                //VldUser
	               " "," "," ",;                        //Box Port.,Box Esp.,Box Ing.
	               " "," "," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder	               
	               
	               
	 //TAA
		                                                                                         
	Aadd(aSX3, {"TAA",nil,"TAA_FORMUL","C",3,0,; 		 //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0476,STR0476,STR0476,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  //#"Fórmula Meta"
	               STR0477,STR0477,STR0477,;            //Desc. Port.,Desc.Esp.,Desc.Ing. //#"Fórmula da meta"
	               "@!",;                               //Picture
	               'Existcpo("TDP",M->TAA_FORMUL,1)',;  //Valid
	               cUsdNor,;                            //Usado
	               " " ,;                               //Relacao
	               "TDP",1,cRsvNor," ","S",;             //F3,Nivel,Reserv,Check,Trigger
	               "S","N","A","R"," ",;                //Propri,Browse,Visual,Context,Obrigat
	               " ",;                                //VldUser
	               " "," "," ",;                        //Box Port.,Box Esp.,Box Ing.
	               " "," "," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder  
	               
	Aadd(aSX3, {"TAA",nil,"TAA_DESMET","C",40,0,; 		 //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0478,STR0478,STR0478,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  //#"Desc Formula"
	               STR0479,STR0479,STR0479,;            //Desc. Port.,Desc.Esp.,Desc.Ing. //#"Descrição da Fórmula"
	               "",;	                               //Picture
	               "",;  										//Valid
	               cUsdNor,;                            //Usado
	               'POSICIONE("TDP",1,XFILIAL("TDP")+M->TAA_FORMUL,"TDP_DESCRI")' ,;                               //Relacao
	               "",1,cRsvNor," "," ",;	             //F3,Nivel,Reserv,Check,Trigger
	               "S","N","V","V"," ",;                //Propri,Browse,Visual,Context,Obrigat
	               " ",;                                //VldUser
	               " "," "," ",;                        //Box Port.,Box Esp.,Box Ing.
	               " "," "," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder
	               
	               
	Aadd(aSX3, {"TAA",nil,"TAA_METINI","N",12,3,; 		 //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0480,STR0480,STR0480,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  //#"Meta Inicial"
	               STR0480,STR0480,STR0480,;            //Desc. Port.,Desc.Esp.,Desc.Ing. //#"Meta Inicial"
	               "@E 99,999,999.999",;                               //Picture
	               'SG090VMET()',;  //Valid
	               cUsdNor,;                            //Usado
	               " " ,;                               //Relacao
	               "",1,cRsvNor," "," ",;             //F3,Nivel,Reserv,Check,Trigger
	               "S","N","A","R"," ",;                //Propri,Browse,Visual,Context,Obrigat
	               " ",;                                //VldUser
	               " "," "," ",;                        //Box Port.,Box Esp.,Box Ing.
	               " "," "," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder
	     
	Aadd(aSX3, {"TAA",nil,"TAA_METFIM","N",12,3,; 		 //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0481,STR0481,STR0481,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  //#"Meta Final"
	               STR0481,STR0481,STR0481,;            //Desc. Port.,Desc.Esp.,Desc.Ing. //#"Meta Final"
	               "@E 99,999,999.999",;                               //Picture
	               'SG090VMET()',;  //Valid
	               cUsdNor,;                            //Usado
	               " " ,;                               //Relacao
	               "",1,cRsvNor," "," ",;             //F3,Nivel,Reserv,Check,Trigger
	               "S","N","A","R"," ",;                //Propri,Browse,Visual,Context,Obrigat
	               " ",;                                //VldUser
	               " "," "," ",;                        //Box Port.,Box Esp.,Box Ing.
	               " ",'M->TAA_TIPMET == "3"'," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder
	 
	Aadd(aSX3, {"TAA",nil,"TAA_UNIMET","C",2,0,; 		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0482,STR0482,STR0482,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  //#"Unidade Meta"
	               STR0483,STR0483,STR0483,;            //Desc. Port.,Desc.Esp.,Desc.Ing. //#"Unidade de Medida da Meta"
	               "@!",;                               	//Picture
	               'ExistCpo("SAH",M->TAA_UNIMET,1)',;                                 //Valid
	               cUsdNor,;                            //Usado
	               " " ,;                               //Relacao
	               "SAH",1,cRsvNor," "," ",;            //F3,Nivel,Reserv,Check,Trigger
	               "S","N","A","R"," ",;                //Propri,Browse,Visual,Context,Obrigat
	               " ",;                                //VldUser
	               " "," "," ",;                        //Box Port.,Box Esp.,Box Ing.
	               " "," "," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder
	               

	Aadd(aSX3, {"TAA",nil,"TAA_FORFEC","C",3,0,; 		 //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0484,STR0484,STR0484,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  //#"Form. Fech."
	               STR0485,STR0485,STR0485,;            //Desc. Port.,Desc.Esp.,Desc.Ing. //#"Fórmula de Fechamento"
	               "@!",;                               //Picture
	               'Existcpo("TDP",M->TAA_FORFEC,1)',;  //Valid
	               cUsdNor,;                            //Usado
	               " " ,;                               //Relacao
	               "TDP",1,cRsvNor," ","S",;             //F3,Nivel,Reserv,Check,Trigger
	               "S","N","A","R"," ",;                //Propri,Browse,Visual,Context,Obrigat
	               " ",;                                //VldUser
	               " "," "," ",;                        //Box Port.,Box Esp.,Box Ing.
	               " "," "," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder               
	
Aadd(aSX3, {"TAA",nil,"TAA_DESFFE","C",40,0,; 		 //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0478,STR0478,STR0478,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  //#"Desc Formula"
	               STR0479,STR0479,STR0479,;            //Desc. Port.,Desc.Esp.,Desc.Ing. //#"Descrição da Fórmula"
	               "",;	                               //Picture
	               "",;  										//Valid
	               cUsdNor,;                            //Usado
	               'POSICIONE("TDP",1,XFILIAL("TDP")+M->TAA_FORFEC,"TDP_DESCRI")' ,;                               //Relacao
	               "",1,cRsvNor," "," ",;	             //F3,Nivel,Reserv,Check,Trigger
	               "S","N","V","V"," ",;                //Propri,Browse,Visual,Context,Obrigat
	               " ",;                                //VldUser
	               " "," "," ",;                        //Box Port.,Box Esp.,Box Ing.
	               " "," "," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder
	               
	               
	Aadd(aSX3, {"TAA",nil,"TAA_TIPMET","C",1,0,; 		 //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0486,STR0486,STR0486,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  //#"Tipo da Meta"
	               STR0486,STR0486,STR0486,;            //Desc. Port.,Desc.Esp.,Desc.Ing. //#"Tipo da Meta"
	               "",;                               //Picture
	               'Pertence("123456")',;  //Valid
	               cUsdNor,;                            //Usado
	               " " ,;                               //Relacao
	               "",1,cRsvNor," ","S",;             //F3,Nivel,Reserv,Check,Trigger
	               "S","N","A","R"," ",;                //Propri,Browse,Visual,Context,Obrigat
	               " ",;                                //VldUser
	               "1=>;2=>=;3=entre;4=<=;5=<;6==","1=>;2=>=;3=entre;4=<=;5=<;6==","1=>;2=>=;3=entre;4=<=;5=<;6==",; //Box Port.,Box Esp.,Box Ing.
	               " "," "," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder               
	               
	AADD(aSX3, {"TAA",nil,"TAA_DTPRFI","C",1,0,; 		 //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0487,STR0487,STR0487,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  //#"Final. Prev."
	               STR0488,STR0488,STR0488,;            //Desc. Port.,Desc.Esp.,Desc.Ing. //#"Finaliza na data prevista"
	               "",;                               //Picture
	               'Pertence("12")'		,;  //Valid
	               cUsdNor,;                            //Usado
	               " " ,;                               //Relacao
	               "",1,cRsvNor," "," ",;             //F3,Nivel,Reserv,Check,Trigger
	               "S","N","A","R"," ",;                //Propri,Browse,Visual,Context,Obrigat
	               " ",;                                //VldUser
	               STR0171,STR0171,STR0171,; //Box Port.,Box Esp.,Box Ing.
	               " "," "," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder  
	               
	               
	//	TBK
	
	Aadd(aSX3, {"TBK",nil,"TBK_CODFOR","C",3,0,; 		 //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0471,STR0471,STR0471,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  //#"Fórmula Meta"
	               STR0472,STR0472,STR0472,;            //Desc. Port.,Desc.Esp.,Desc.Ing. //#"Código da Fórmula"
	               "@!",;                               //Picture
	               '',;  //Valid
	               cNaoUsado,;                            //Usado
	               " " ,;                               //Relacao
	               "",1,cNaoRsrv," "," ",;             //F3,Nivel,Reserv,Check,Trigger
	               "S","N","A","R"," ",;                //Propri,Browse,Visual,Context,Obrigat
	               " ",;                                //VldUser
	               " "," "," ",;                        //Box Port.,Box Esp.,Box Ing.
	               " "," "," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder  



/***************************************************
// -- Help
***************************************************/

aAdd(aHelp,{"TDN_FILIAL",STR0059})//#"Filial do Sistema."
aAdd(aHelp,{"TDN_VAR",STR0462})//#"Codigo da variável utilizada nas fórmulas de medição do processo de Objetivos e Metas."
aAdd(aHelp,{"TDN_DESCRI",STR0461})//#"Descrição da Variável."
aAdd(aHelp,{"TDN_UM",STR0463})//#"Unidade de Medida da Variável."        


aAdd(aHelp,{"TDO_FILIAL",STR0059})//#"Filial do Sistema."
aAdd(aHelp,{"TDO_VAR",STR0462})//#"Codigo da variável utilizada nas fórmulas de medição do processo de Objetivos e Metas."
aAdd(aHelp,{"TDO_DTINI",STR0468})//#"Data inicial de vigência do resultado."
aAdd(aHelp,{"TDO_DTFIM",STR0469})//#"Data final de vigência do resultado."
aAdd(aHelp,{"TDO_RESULT",STR0507})//#"Definição do valor da variável referente ao período."

aAdd(aHelp,{"TDP_FILIAL",STR0059})//#"Filial do Sistema."
aAdd(aHelp,{"TDP_CODFOR",STR0475})//#"Codigo da fórmula de medição do processo de objetivos e metas."
aAdd(aHelp,{"TDP_DESCRI",STR0473})//#"Descrição da fórmula."
aAdd(aHelp,{"TDP_FORMUL",STR0474+" SYP"})//#"Chave Memo SYP."

aAdd(aHelp,{"TAA_FORMUL",STR0489})//#"Fórmula utilizada para calcular o resultado do objetivo atingido a cada período."
aAdd(aHelp,{"TAA_DESMET",STR0479})//#"Descrição da fórmula."
aAdd(aHelp,{"TAA_METINI",STR0504})//#"Definição do valor inicial da meta."
aAdd(aHelp,{"TAA_METFIM",STR0505})//#"Definição do valor final da meta."
aAdd(aHelp,{"TAA_UNIMET",STR0483})//#"Unidade de Medida da Meta." 
aAdd(aHelp,{"TAA_FORFEC",STR0490})//#"Fórmula utilizada para fechamento do objetivo."
aAdd(aHelp,{"TAA_DESFFE",STR0479})//#"Descrição da fórmula."                         
aAdd(aHelp,{"TAA_TIPMET",STR0506})//#"Definição do tipo de meta correspondente ao plano de ação (>; >=; entre; <=; <; =)."
aAdd(aHelp,{"TAA_DTPRFI",STR0491})//#"Informe se o plano de ação finalizará na data prevista. 1=Sim; 2Não."


aAdd(aHelp,{"TAA_CODFOR",STR0472})//#"Código da Fórmula."


/***************************************************
// -- SX7
***************************************************/

aAdd(aSx7,{'TAA_FORMUL','001','TDP->TDP_DESCRI',; //dominio, sequencia, regra
		'TAA_DESMET','P','S','TDP',1,'xFilial("TAA")+M->TAA_FORMUL','','S'}) //contradominio,tipo,posiciona,alias,ordem,chave,condicao,propriedade
		
aAdd(aSx7,{'TAA_FORFEC','001','TDP->TDP_DESCRI',; //dominio, sequencia, regra
		'TAA_DESFFE','P','S','TDP',1,'xFilial("TAA")+M->TAA_FORFEC','','S'}) //contradominio,tipo,posiciona,alias,ordem,chave,condicao,propriedade

aAdd(aSx7,{'TAA_TIPMET','001','IIF(M->TAA_TIPMET == "3", M->TAA_METINI, 0)',; //dominio, sequencia, regra
		'TAA_METFIM','P','N','',,'','','S'}) //contradominio,tipo,posiciona,alias,chave,ordem,condicao,propriedade
		

/***************************************************
// -- SX9
***************************************************/

aADD(aSX9, {"SAH","   ","TDN","AH_UNIMED"	,"TDN_UM" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TDP","   ","TAA","TDP_CODFOR","TAA_FORMUL" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TDP","   ","TAA","TDP_CODFOR","TAA_FORFEC" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"SAH","   ","TAA","AH_UNIMED"	,"TAA_UNIMET" ,"S","1","N"," ","S","S"})

	
	
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fGAB31Fim
Define as mudancas a serem apos o termino do update.

@author Thiago Henrique dos Santos
@since 07/02/2012
@version P10
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fGAB16Fim()                         


Return .T.
                                                    
