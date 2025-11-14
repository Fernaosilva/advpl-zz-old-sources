#INCLUDE "UPDMDTCH1.ch"
#Include "Protheus.ch"

#define UPDVERSAO 2

//---------------------------------------------------------------------
/*{Protheus.doc} UPDMDT70
Criação dos campos do OHSAS18001

@return Nil

@sample
U_UPDMDT70()

@author Jackson Machado
@since 18/01/2013
@version 1.0
//---------------------------------------------------------------------
*/ 
User Function UPDMDT70()

	Local cModulo := "MDT"
	Local bPrepar := { | | fInicio() }
	Local nVersao := UPDVERSAO
	Local bFinish := { | | fFinal() }
	Local bVerEmp := { | | fVerEmp() } 
	
	NGCriaUpd( cModulo , bPrepar , nVersao , bFinish , bVerEmp )

Return 
//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Funcao que carrega variaveis para alteracao do dicionario.
Uso UPDMDT70

@return Nil

@sample
fInicio()

@author Jackson Machado
@since 18/03/2013
/*/
//---------------------------------------------------------------------
Static Function fInicio()
    
	Local nPosic	:= 0
	Local nTamFil	:= If(FindFunction("FwSizeFilial"),FwSizeFilial(),2)
	Local aArea		:= {}	
	Local aModeAcc	:= { { "TC6" , { "E" , "E" , "E" } } }
	
	aSX2      		:= {}
	aSX3      		:= {}
	aSX3Alter		:= {}
	aSX6      		:= {}
	aSX7      		:= {}
	aSX7Alter 		:= {}
	aSIX      		:= {}
	aHelp     		:= {}
	
	fTratMode( @aModeAcc )
	
	//-----------------
	// Criacao de SX2
	//-----------------
	
	//Perigos TG1 - TA4					
	aAdd( aSX2 , { "TG1" , "" , ;//X2_CHAVE // X2_PATH
						STR0002 , ;//X2_NOME //"Perigos"
						STR0002 , ;//X2_NOMESPA //"Perigos"
						STR0002 , ;//X2_NOMEENG //"Perigos"
						"E" , "TG1_FILIAL+TG1_CODPER" } )//X2_MODO // X2_UNICO
						
	//Criterios de Avaliacao do Perigo TG2 - TA6
	aAdd( aSX2 , { "TG2" , "" , ;//X2_CHAVE // X2_PATH
						STR0003 , ;//X2_NOME //"Critérios de Aval do Perigo"
						STR0003 , ;//X2_NOMESPA //"Critérios de Aval do Perigo"
						STR0003 , ;//X2_NOMEENG //"Critérios de Aval do Perigo"
						"E" , "TG2_FILIAL+TG2_CODAVA" } )//X2_MODO // X2_UNICO
	
	//Opções de Avaliação do Perigo TG3 - TA7
	aAdd( aSX2 , { "TG3" , "" , ;//X2_CHAVE // X2_PATH
						STR0004 , ;//X2_NOME //"Opção de Avaliação do Perigo"
						STR0004 , ;//X2_NOMESPA //"Opção de Avaliação do Perigo"
						STR0004 , ;//X2_NOMEENG //"Opção de Avaliação do Perigo"
						"E" , "TG3_FILIAL + TG3_CODAVA + TG3_CODOPC" } )//X2_MODO // X2_UNICO
	     
	//Classes TG4 - TA8					
	aAdd( aSX2 , { "TG4" , "" , ;//X2_CHAVE // X2_PATH
						STR0005 , ;//X2_NOME //"Classes"
						STR0005 , ;//X2_NOMESPA //"Classes"
						STR0005 , ;//X2_NOMEENG //"Classes"
						"E" , "TG4_FILIAL+TG4_CODCLA" } )//X2_MODO // X2_UNICO
						
	//Avaliação x Perigo TG5 - TA9
	aAdd( aSX2 , { "TG5" , "" , ;//X2_CHAVE // X2_PATH
						STR0006 , ;//X2_NOME //"Avaliação x Perigo"
						STR0006 , ;//X2_NOMESPA //"Avaliação x Perigo"
						STR0006 , ;//X2_NOMEENG //"Avaliação x Perigo"
						"E" , "TG5_FILIAL+TG5_CODPER+TG5_CODAVA+TG5_CODOPC+DTOS(TG5_DTRESU)" } )//X2_MODO // X2_UNICO
	
	//Analise de Risco TG6 - TAB					
	aAdd( aSX2 , { "TG6" , "" , ;//X2_CHAVE // X2_PATH
						STR0007 , ;//X2_NOME //"Resultado Avaliação"
						STR0007 , ;//X2_NOMESPA //"Resultado Avaliação"
						STR0007 , ;//X2_NOMEENG //"Resultado Avaliação"
						"E" , "TG6_FILIAL+TG6_ORDEM+TG6_CODPER" } )//X2_MODO // X2_UNICO
	 
	//Avaliação x Perigo TG7 - TAD
	aAdd( aSX2 , { "TG7" , "" , ;//X2_CHAVE // X2_PATH
						STR0006 , ;//X2_NOME //"Avaliação x Perigo"
						STR0006 , ;//X2_NOMESPA //"Avaliação x Perigo"
						STR0006 , ;//X2_NOMEENG //"Avaliação x Perigo"
						"E" , "TG7_FILIAL+TG7_ORDEM+TG7_CODAVA+TG7_CODOPC" } )//X2_MODO // X2_UNICO
	
	//Dano TG8 - TAE					
	aAdd( aSX2 , { "TG8" , "" , ;//X2_CHAVE // X2_PATH
						STR0008 , ;//X2_NOME //"Dano"
						STR0008 , ;//X2_NOMESPA //"Dano"
						STR0008 , ;//X2_NOMEENG //"Dano"
						"E" , "TG8_FILIAL+TG8_CODDAN" } )//X2_MODO // X2_UNICO
	
	//Perigo x Area TG9 - TAG
	aAdd( aSX2 , { "TG9" , "" , ;//X2_CHAVE // X2_PATH
						STR0009 , ;//X2_NOME //"Perigo x Área"
						STR0009 , ;//X2_NOMESPA //"Perigo x Área"
						STR0009 , ;//X2_NOMEENG //"Perigo x Área"
						"E" , "TG9_FILIAL+TG9_CODPER+TG9_CODEST+TG9_CODNIV" } )//X2_MODO // X2_UNICO
						
	//Dano x Requisito TGA - TAI					
	aAdd( aSX2 , { "TGA" , "" , ;//X2_CHAVE // X2_PATH
						STR0010 , ;//X2_NOME //"Requisitos do Dano"
						STR0010 , ;//X2_NOMESPA //"Requisitos do Dano"
						STR0010 , ;//X2_NOMEENG //"Requisitos do Dano"
						"E" , "TGA_FILIAL+TGA_CODDAN+TGA_CODLEG" } )//X2_MODO // X2_UNICO
	
	//Perigo x Requisito TGB - TAJ
	aAdd( aSX2 , { "TGB" , "" , ;//X2_CHAVE // X2_PATH
						STR0011 , ;//X2_NOME //"Perigo x Requisito"
						STR0011 , ;//X2_NOMESPA //"Perigo x Requisito"
						STR0011 , ;//X2_NOMEENG //"Perigo x Requisito"
						"E" , "TGB_FILIAL+TGB_CODPER+TGB_CODLEG" } )//X2_MODO // X2_UNICO
	
	//Pessoas Expostas ao Dano TGC - TAN
	aAdd( aSX2 , { "TGC" , "" , ;//X2_CHAVE // X2_PATH
						STR0012 , ;//X2_NOME //"Pessoas Expostas ao Dano"
						STR0012 , ;//X2_NOMESPA //"Pessoas Expostas ao Dano"
						STR0012 , ;//X2_NOMEENG //"Pessoas Expostas ao Dano"
						"E" , "TGC_FILIAL+TGC_ORDEM+TGC_MAT" } )//X2_MODO // X2_UNICO

	//Histórico de Avaliações TGD - TAO
	aAdd( aSX2 , { "TGD" , "" , ;//X2_CHAVE // X2_PATH
						STR0013 , ;//X2_NOME //"Histórico Avaliações"
						STR0013 , ;//X2_NOMESPA //"Histórico Avaliações"
						STR0013 , ;//X2_NOMEENG //"Histórico Avaliações"
						"E" , "TGD_FILIAL+TGD_CODHIS+TGD_ORDEM" } )//X2_MODO // X2_UNICO

	//Histórico Critérios Avaliação TGE - TAP
	aAdd( aSX2 , { "TGE" , "" , ;//X2_CHAVE // X2_PATH
						STR0014 , ;//X2_NOME //"Histórico Critérios Avaliação"
						STR0014 , ;//X2_NOMESPA //"Histórico Critérios Avaliação"
						STR0014 , ;//X2_NOMEENG //"Histórico Critérios Avaliação"
						"E" , "TGE_FILIAL+TGE_CODHIS+TGE_ORDEM+TGE_CODAVA+TGE_CODOPC" } )//X2_MODO // X2_UNICO
	
	//Novas Tabelas de Multiplo Relacionamento
	//Planos de Ação da Análise TGF
	aAdd( aSX2 , { "TGF" , "" , ;//X2_CHAVE // X2_PATH
						STR0015 , ;//X2_NOME //"Planos de Ação da Análise"
						STR0015 , ;//X2_NOMESPA //"Planos de Ação da Análise"
						STR0015 , ;//X2_NOMEENG //"Planos de Ação da Análise"
						"E" , "TGF_FILIAL+TGF_ANALIS+TGF_CODPLA" } )//X2_MODO // X2_UNICO
	//Planos Emergenciais da Análise TGG
	aAdd( aSX2 , { "TGG" , "" , ;//X2_CHAVE // X2_PATH
						STR0016 , ;//X2_NOME //"Planos Emergenciais da Análise"
						STR0016 , ;//X2_NOMESPA //"Planos Emergenciais da Análise"
						STR0016 , ;//X2_NOMEENG //"Planos Emergenciais da Análise"
						"E" , "TGG_FILIAL+TGG_ANALIS+TGG_CODPLA" } )//X2_MODO // X2_UNICO
	//Objetivos da Análise TGH
	aAdd( aSX2 , { "TGH" , "" , ;//X2_CHAVE // X2_PATH
						STR0017 , ;//X2_NOME //"Objetivos da Análise"
						STR0017 , ;//X2_NOMESPA //"Objetivos da Análise"
						STR0017 , ;//X2_NOMEENG //"Objetivos da Análise"
						"E" , "TGH_FILIAL+TGH_ANALIS+TGH_CODOBJ" } )//X2_MODO // X2_UNICO
	//Monitoramentos da Análise TGI
	aAdd( aSX2 , { "TGI" , "" , ;//X2_CHAVE // X2_PATH
						STR0018 , ;//X2_NOME //"Monitoramentos da Análise"
						STR0018 , ;//X2_NOMESPA //"Monitoramentos da Análise"
						STR0018 , ;//X2_NOMEENG //"Monitoramentos da Análise"
						"E" , "TGI_FILIAL+TGI_ANALIS+TGI_CODMON" } )//X2_MODO // X2_UNICO
	//Histórico
	//Planos de Ação da Análise TGJ
	aAdd( aSX2 , { "TGJ" , "" , ;//X2_CHAVE // X2_PATH
						STR0019 , ;//X2_NOME //"Hist. Planos de Ação da Análise"
						STR0019 , ;//X2_NOMESPA //"Hist. Planos de Ação da Análise"
						STR0019 , ;//X2_NOMEENG //"Hist. Planos de Ação da Análise"
						"E" , "TGJ_FILIAL+TGJ_CODHIS+TGJ_ANALIS+TGJ_CODPLA" } )//X2_MODO // X2_UNICO
	//Planos Emergenciais da Análise TGK
	aAdd( aSX2 , { "TGK" , "" , ;//X2_CHAVE // X2_PATH
						STR0020 , ;//X2_NOME //"Hist. Planos Emergenciais da Análise"
						STR0020 , ;//X2_NOMESPA //"Hist. Planos Emergenciais da Análise"
						STR0020 , ;//X2_NOMEENG //"Hist. Planos Emergenciais da Análise"
						"E" , "TGK_FILIAL+TGK_CODHIS+TGK_ANALIS+TGK_CODPLA" } )//X2_MODO // X2_UNICO
	//Objetivos da Análise TGL
	aAdd( aSX2 , { "TGL" , "" , ;//X2_CHAVE // X2_PATH
						STR0021 , ;//X2_NOME //"Hist. Objetivos da Análise"
						STR0021 , ;//X2_NOMESPA //"Hist. Objetivos da Análise"
						STR0021 , ;//X2_NOMEENG //"Hist. Objetivos da Análise"
						"E" , "TGL_FILIAL+TGL_CODHIS+TGL_ANALIS+TGL_CODOBJ" } )//X2_MODO // X2_UNICO
	//Monitoramentos da Análise TGM
	aAdd( aSX2 , { "TGM" , "" , ;//X2_CHAVE // X2_PATH
						STR0022 , ;//X2_NOME //"Hist. Monitoramentos da Análise"
						STR0022 , ;//X2_NOMESPA //"Hist. Monitoramentos da Análise"
						STR0022 , ;//X2_NOMEENG //"Hist. Monitoramentos da Análise"
						"E" , "TGM_FILIAL+TGM_CODHIS+TGM_ANALIS+TGM_CODMON" } )//X2_MODO // X2_UNICO
	
	//Formulas das Análises TGN
	aAdd( aSX2 , { "TGN" , "" , ;//X2_CHAVE // X2_PATH
						STR0007 + " x " + STR0001, ;//X2_NOME //"Resultado Avaliação"###"Fórmula"
						STR0007 + " x " + STR0001, ;//X2_NOMESPA //"Resultado Avaliação"###"Fórmula"
						STR0007 + " x " + STR0001, ;//X2_NOMEENG //"Resultado Avaliação"###"Fórmula"
						"E" , "TGN_FILIAL+TGN_ANALIS+TGN_CODFOR" } )//X2_MODO // X2_UNICO
	//Formulas das Análises TGO
	aAdd( aSX2 , { "TGO" , "" , ;//X2_CHAVE // X2_PATH
						STR0143 + " " + STR0007 + " x " + STR0001, ;//X2_NOME //"Histórico"###"Resultado Avaliação"###"Fórmula"
						STR0143 + " " + STR0007 + " x " + STR0001, ;//X2_NOMESPA //"Histórico"###"Resultado Avaliação"###"Fórmula"
						STR0143 + " " + STR0007 + " x " + STR0001, ;//X2_NOMEENG //"Histórico"###"Resultado Avaliação"###"Fórmula"
						"E" , "TGO_FILIAL+TGO_CODHIS+TGO_ANALIS+TGO_CODFOR" } )//X2_MODO // X2_UNICO
						
	//Revisao TGP					
	aAdd( aSX2 , { "TGP" , "" , ;//X2_CHAVE // X2_PATH
						STR1255 , ;//X2_NOME//"Revisões"
						STR1255 , ;//X2_NOMESPA
						STR1255 , ;//X2_NOMEENG
						"E" , "TGP_FILIAL+TGP_REVISA" } )//X2_MODO // X2_UNICO
	
	//Danos x Ocorrências
	nPosic := aScan( aModeAcc , { | x | x[ 1 ] == "TC6" } )
	aAdd( aSX2 , { "TCY" , "" , ;//X2_CHAVE // X2_PATH
						STR0008 + " x " + STR0171 , ;//X2_NOME //"Danos x Ocorrências"
						STR0008 + " x " + STR0171 , ;//X2_NOMESPA //"Danos x Ocorrências"
						STR0008 + " x " + STR0171 , ;//X2_NOMEENG //"Danos x Ocorrências"
						aModeAcc[ nPosic , 2 , 3 ] , "TCY_FILIAL+TCY_CODOCO+TCY_CODDAN" , aModeAcc[ nPosic , 2 , 2 ] , aModeAcc[ nPosic , 2 , 1 ] } )//X2_MODO // X2_UNICO //X2_MODOUN // X2_MODOEM
																					
	//---------------------
	// Utilizacao de SX2
	//---------------------
	//Indicador de Flag
	aAdd( aSX2 , { "TAU" , Nil , STR0023 , STR0023 , STR0023 } ) //"Política"###"Política"###"Política"
	aAdd( aSX2 , { "TCD" } )
	aAdd( aSX2 , { "TCH" } )
	aAdd( aSX2 , { "TCO" } )
	aAdd( aSX2 , { "TBH" , Nil , STR0024 , STR0024 , STR0024 } ) //"Objetivos"###"Objetivos"###"Objetivos"
	
	//Integridade Relacional - SX9
	aAdd( aSX2 , { "SRJ" } )
	aAdd( aSX2 , { "TA0" } )
	aAdd( aSX2 , { "TAA" } )
	aAdd( aSX2 , { "TAF" } )
	aAdd( aSX2 , { "TN0" } )
	
	//Novos vinculos
	aAdd( aSX2 , { "TBG" , Nil , Nil , Nil , Nil , Nil , "TBG_FILIAL+TBG_CODPLA+TBG_SEQUEN+TBG_TIPQUE+TBG_CODCHK" } )
	aAdd( aSX2 , { "TBQ" , Nil , Nil , Nil , Nil , Nil , "TBQ_FILIAL+TBQ_ORDEM+TBQ_PLANO+TBQ_TIPQUE+TBQ_CHKLIS" } )
	aAdd( aSX2 , { "TBB" } )
	aAdd( aSX2 , { "TNC" } )
	aAdd( aSX2 , { "TCG" , Nil , Nil , Nil , Nil , Nil , "TCG_FILIAL+TCG_CODMON+TCG_TIPRES+TCG_CODRES" } )
	
	//Novos campos
	aAdd( aSX2 , { "TNI" } )
	
	//-----------------
	// Criacao de SX3
	//-----------------					
	//Perigos
	aAdd( aSX3 , { "TG1" , "01" , "TG1_FILIAL" , "C" , nTamFil , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG1" , "02" , "TG1_CODPER" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0031 , ;//X3_TITULO //"Perigo"
						STR0031 , ;//X3_TITSPA //"Perigo"
						STR0031 , ;//X3_TITENG //"Perigo"
						STR0032 , ;//X3_DESCRIC //"Código do Perigo"
						STR0032 , ;//X3_DESCSPA //"Código do Perigo"
						STR0032 , ;//X3_DESCENG //"Código do Perigo"
						"@!" , "ExistChav( 'TG1' , M->TG1_CODPER ) .AND. FREEFORUSE( 'TG1' )" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG1" , "03" , "TG1_DESCRI" , "C" , 70 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0033 , ;//X3_TITULO //"Descrição"
						STR0033 , ;//X3_TITSPA //"Descrição"
						STR0033 , ;//X3_TITENG //"Descrição"
						STR0034 , ;//X3_DESCRIC //"Descricao do Perigo"
						STR0034 , ;//X3_DESCSPA //"Descricao do Perigo"
						STR0034 , ;//X3_DESCENG //"Descricao do Perigo"
						"@!" , "" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG1" , "04" , "TG1_AGENTE" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0035 , ;//X3_TITULO //"Agente"
						STR0035 , ;//X3_TITSPA //"Agente"
						STR0035 , ;//X3_TITENG //"Agente"
						STR0035 , ;//X3_DESCRIC //"Agente"
						STR0035 , ;//X3_DESCSPA //"Agente"
						STR0035 , ;//X3_DESCENG //"Agente"
						"@!" , "ExistCPO( 'TMA' , M->TG1_AGENTE )" , X3_NAOALTERA_USADO , " " , "TMA" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "S" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						" " , ;//X3_CBOX
						" " , ;//X3_CBOXSPA
						" " , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG1" , "05" , "TG1_NOMAGE" , "C" , 20 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0036 , ;//X3_TITULO //"Nome Agente"
						STR0036 , ;//X3_TITSPA //"Nome Agente"
						STR0036 , ;//X3_TITENG //"Nome Agente"
						STR0037 , ;//X3_DESCRIC //"Nome do Agente de Risco"
						STR0037 , ;//X3_DESCSPA //"Nome do Agente de Risco"
						STR0037 , ;//X3_DESCENG //"Nome do Agente de Risco"
						"@!" , " " , X3_EMUSO_USADO , "TMA->( vDisp( TG1->TG1_AGENTE , 'TMA_NOMAGE' ) )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "V" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						" " , ;//X3_CBOX
						" " , ;//X3_CBOXSPA
						" " , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"If( TMA->( dbSeek( xFilial( 'TMA' ) + TG1->TG1_AGENTE ) ) , TMA->TMA_NOMAGE ,'')" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG1" , "06" , "TG1_FONTE" , "C" , 8 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0038 , ;//X3_TITULO //"Fonte Gerad."
						STR0038 , ;//X3_TITSPA //"Fonte Gerad."
						STR0038 , ;//X3_TITENG //"Fonte Gerad."
						STR0039 , ;//X3_DESCRIC //"Fonte Geradora"
						STR0039 , ;//X3_DESCSPA //"Fonte Geradora"
						STR0039 , ;//X3_DESCENG //"Fonte Geradora"
						"@!" , "EXISTCPO( 'TN7' , M->TG1_FONTE )" , X3_NAOALTERA_USADO , " " , "TN7" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "S" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						" " , ;//X3_CBOX
						" " , ;//X3_CBOXSPA
						" " , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG1" , "07" , "TG1_NOMFON" , "C" , 20 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0040 , ;//X3_TITULO //"Nome Fonte"
						STR0040 , ;//X3_TITSPA //"Nome Fonte"
						STR0040 , ;//X3_TITENG //"Nome Fonte"
						STR0041 , ;//X3_DESCRIC //"Nome da Fonte Geradora"
						STR0041 , ;//X3_DESCSPA //"Nome da Fonte Geradora"
						STR0041 , ;//X3_DESCENG //"Nome da Fonte Geradora"
						"@!" , " " , X3_EMUSO_USADO , "TN7->( vDisp( TG1->TG1_FONTE , 'TN7_NOMFON' ) )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "V" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						" " , ;//X3_CBOX
						" " , ;//X3_CBOXSPA
						" " , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"If(TN7->(dbSeek( xFilial( 'TN7' ) + TG1->TG1_FONTE ) ) , TN7->TN7_NOMFON ,'')" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG1" , "08" , "TG1_UNIMED" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0042 , ;//X3_TITULO //"Unid. Med."
						STR0042 , ;//X3_TITSPA //"Unid. Med."
						STR0042 , ;//X3_TITENG //"Unid. Med."
						STR0043 , ;//X3_DESCRIC //"Unidade de Medição"
						STR0043 , ;//X3_DESCSPA //"Unidade de Medição"
						STR0043 , ;//X3_DESCENG //"Unidade de Medição"
						"@!" , "EXISTCPO( 'SX5' , '62' + M->TG1_UNIMED )" , X3_EMUSO_USADO , "" , "62" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG1" , "09" , "TG1_OBSERV" , "M" , 10 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0044 , ;//X3_TITULO //"Observações"
						STR0044 , ;//X3_TITSPA //"Observações"
						STR0044 , ;//X3_TITENG //"Observações"
						STR0045 , ;//X3_DESCRIC //"Observações do Perigo"
						STR0045 , ;//X3_DESCSPA //"Observações do Perigo"
						STR0045 , ;//X3_DESCENG //"Observações do Perigo"
						"@!" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	
	//Criterios de Avaliacao do Perigo
	aAdd( aSX3 , { "TG2" , "01" , "TG2_FILIAL" , "C" , nTamFil , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG2" , "02" , "TG2_CODAVA" , "C" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0046 , ;//X3_TITULO //"Critério"
						STR0046 , ;//X3_TITSPA //"Critério"
						STR0046 , ;//X3_TITENG //"Critério"
						STR0047 , ;//X3_DESCRIC //"Cód Critério de Avaliação"
						STR0047 , ;//X3_DESCSPA //"Cód Critério de Avaliação"
						STR0047 , ;//X3_DESCENG //"Cód Critério de Avaliação"
						"@!" , "EXISTCHAV( 'TG2' , M->TG2_CODAVA ) .AND. FREEFORUSE( 'TG2' )" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG2" , "03" , "TG2_DESCRI" , "C" , 40 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0048 , ;//X3_TITULO //"Descricao"
						STR0048 , ;//X3_TITSPA //"Descricao"
						STR0048 , ;//X3_TITENG //"Descricao"
						STR0048 , ;//X3_DESCRIC //"Descricao"
						STR0048 , ;//X3_DESCSPA //"Descricao"
						STR0048 , ;//X3_DESCENG //"Descricao"
						"@!" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG2" , "04" , "TG2_TIPO" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0049 , ;//X3_TITULO //"Tipo Aval."
						STR0049 , ;//X3_TITSPA //"Tipo Aval."
						STR0049 , ;//X3_TITENG //"Tipo Aval."
						STR0050 , ;//X3_DESCRIC //"Tipo de Avalicao"
						STR0050 , ;//X3_DESCSPA //"Tipo de Avalicao"
						STR0050 , ;//X3_DESCENG //"Tipo de Avalicao"
						"@!" , "Pertence('123')" , X3_EMUSO_USADO , "IF(INCLUI , '1' , TG2->TG2_TIPO)" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0051 , ;//X3_CBOX //"1=Perigo;2=Dano;3=Localização"
						STR0051 , ;//X3_CBOXSPA //"1=Perigo;2=Dano;3=Localização"
						STR0051 , ;//X3_CBOXENG //"1=Perigo;2=Dano;3=Localização"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"MDT850Brw( M->TG2_TIPO )" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG2" , "05" , "TG2_TITULO" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0052 , ;//X3_TITULO //"Titulo"
						STR0052 , ;//X3_TITSPA //"Titulo"
						STR0052 , ;//X3_TITENG //"Titulo"
						STR0053 , ;//X3_DESCRIC //"Titulo da Avaliacao"
						STR0053 , ;//X3_DESCSPA //"Titulo da Avaliacao"
						STR0053 , ;//X3_DESCENG //"Titulo da Avaliacao"
						"@!" , "PERTENCE( '12' )" , X3_EMUSO_USADO , "IF( INCLUI , '1' , M->TG2_TITULO )" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "V" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0054 , ;//X3_CBOX //"1=Caracterizacao;2=Avaliacao"
						STR0054 , ;//X3_CBOXSPA //"1=Caracterizacao;2=Avaliacao"
						STR0054 , ;//X3_CBOXENG //"1=Caracterizacao;2=Avaliacao"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG2" , "06" , "TG2_PESO" , "N" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0055 , ;//X3_TITULO //"Peso"
						STR0055 , ;//X3_TITSPA //"Peso"
						STR0055 , ;//X3_TITENG //"Peso"
						STR0055 , ;//X3_DESCRIC //"Peso"
						STR0055 , ;//X3_DESCSPA //"Peso"
						STR0055 , ;//X3_DESCENG //"Peso"
						"@E 999" , "MDT850Peso()" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "MDT850Tip()" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG2" , "07" , "TG2_MSBLQL" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR1222 , ;//X3_TITULO //"Bloqueado?"
						STR1222 , ;//X3_TITSPA //"Bloqueado?"
						STR1222 , ;//X3_TITENG //"Bloqueado?"
						STR1223 , ;//X3_DESCRIC //"Registro bloqueado"
						STR1223 , ;//X3_DESCSPA //"Registro bloqueado"
						STR1223 , ;//X3_DESCENG //"Registro bloqueado"
						"" , "" , X3_EMUSO_USADO , "'2'" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0073 , ;//X3_CBOX ## "1=Sim;2=Nao"
						STR0073 , ;//X3_CBOXSPA ## "1=Sim;2=Nao"
						STR0073 , ;//X3_CBOXENG ## "1=Sim;2=Nao"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	
	//Opções de Avaliação do Perigo
	aAdd( aSX3 , { "TG3" , "01" , "TG3_FILIAL" , "C" , 2 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG3" , "02" , "TG3_CODAVA" , "C" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0056 , ;//X3_TITULO //"Avaliação"
						STR0056 , ;//X3_TITSPA //"Avaliação"
						STR0056 , ;//X3_TITENG //"Avaliação"
						STR0057 , ;//X3_DESCRIC //"Código Critério Avaliação"
						STR0057 , ;//X3_DESCSPA //"Código Critério Avaliação"
						STR0057 , ;//X3_DESCENG //"Código Critério Avaliação"
						"@!" , "EXISTCPO( 'TG2' , M->TG3_CODAVA )" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG3" , "03" , "TG3_CODOPC" , "C" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0058 , ;//X3_TITULO //"Cod. Opção"
						STR0058 , ;//X3_TITSPA //"Cod. Opção"
						STR0058 , ;//X3_TITENG //"Cod. Opção"
						STR0059 , ;//X3_DESCRIC //"Cód. Opção Critério Aval."
						STR0059 , ;//X3_DESCSPA //"Cód. Opção Critério Aval."
						STR0059 , ;//X3_DESCENG //"Cód. Opção Critério Aval."
						"@!" , "" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "MDT850WHN()" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG3" , "04" , "TG3_OPCAO" , "C" , 30 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0060 , ;//X3_TITULO //"Opcao Aval."
						STR0060 , ;//X3_TITSPA //"Opcao Aval."
						STR0060 , ;//X3_TITENG //"Opcao Aval."
						STR0061 , ;//X3_DESCRIC //"Opcao Criterio de Aval."
						STR0061 , ;//X3_DESCSPA //"Opcao Criterio de Aval."
						STR0061 , ;//X3_DESCENG //"Opcao Criterio de Aval."
						"@!" , "" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "MDT850WHN()" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG3" , "05" , "TG3_PESO" , "N" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0055 , ;//X3_TITULO //"Peso"
						STR0055 , ;//X3_TITSPA //"Peso"
						STR0055 , ;//X3_TITENG //"Peso"
						STR0062 , ;//X3_DESCRIC //"Peso Escolha Criterio"
						STR0062 , ;//X3_DESCSPA //"Peso Escolha Criterio"
						STR0062 , ;//X3_DESCENG //"Peso Escolha Criterio"
						"@E 999" , "MDT850VPE()" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "M->TG2_PESO > 0" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG3" , "06" , "TG3_PLANAC" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0071 , ;//X3_TITULO //"Plano Ação?"
						STR0071 , ;//X3_TITSPA //"Plano Ação?"
						STR0071 , ;//X3_TITENG //"Plano Ação?"
						STR0072 , ;//X3_DESCRIC //"Necessita Plano Ação?"
						STR0072 , ;//X3_DESCSPA //"Necessita Plano Ação?"
						STR0072 , ;//X3_DESCENG //"Necessita Plano Ação?"
						"@!" , "Pertence( '12' )" , X3_EMUSO_USADO , "'2'" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0073 , ;//X3_CBOX //"1=Sim;2=Não"
						STR0073 , ;//X3_CBOXSPA //"1=Sim;2=Não"
						STR0073 , ;//X3_CBOXENG //"1=Sim;2=Não"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG3" , "07" , "TG3_PLANEM" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0074 , ;//X3_TITULO //"Plano Emerg?"
						STR0074 , ;//X3_TITSPA //"Plano Emerg?"
						STR0074 , ;//X3_TITENG //"Plano Emerg?"
						STR0075 , ;//X3_DESCRIC //"Necessita Plano Emerg?"
						STR0075 , ;//X3_DESCSPA //"Necessita Plano Emerg?"
						STR0075 , ;//X3_DESCENG //"Necessita Plano Emerg?"
						"@!" , "Pertence( '12' )" , X3_EMUSO_USADO , "'2'" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0073 , ;//X3_CBOX //"1=Sim;2=Não"
						STR0073 , ;//X3_CBOXSPA //"1=Sim;2=Não"
						STR0073 , ;//X3_CBOXENG //"1=Sim;2=Não"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG3" , "08" , "TG3_OBJETI" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0076 , ;//X3_TITULO //"Objetivo?"
						STR0076 , ;//X3_TITSPA //"Objetivo?"
						STR0076 , ;//X3_TITENG //"Objetivo?"
						STR0077 , ;//X3_DESCRIC //"Exibe Objetivo?"
						STR0077 , ;//X3_DESCSPA //"Exibe Objetivo?"
						STR0077 , ;//X3_DESCENG //"Exibe Objetivo?"
						"@!" , "Pertence( '12' )" , X3_EMUSO_USADO , "'2'" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0073 , ;//X3_CBOX //"1=Sim;2=Nao"
						STR0073 , ;//X3_CBOXSPA //"1=Sim;2=Nao"
						STR0073 , ;//X3_CBOXENG //"1=Sim;2=Nao"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG3" , "09" , "TG3_MONITO" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0081 , ;//X3_TITULO //"Monit.?"
						STR0081 , ;//X3_TITSPA //"Monit.?"
						STR0081 , ;//X3_TITENG //"Monit.?"
						STR0082 , ;//X3_DESCRIC //"Necessita Monitoramento?"
						STR0082 , ;//X3_DESCSPA //"Necessita Monitoramento?"
						STR0082 , ;//X3_DESCENG //"Necessita Monitoramento?"
						"@!" , "Pertence( '12' )" , X3_EMUSO_USADO , "'2'" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0073 , ;//X3_CBOX //"1=Sim;2=Nao"
						STR0073 , ;//X3_CBOXSPA //"1=Sim;2=Nao"
						STR0073 , ;//X3_CBOXENG //"1=Sim;2=Nao"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	
aAdd( aSX3 , { "TG3" , "10" , "TG3_MSBLQL" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR1222 , ;//X3_TITULO //"Bloqueado?"
						STR1222 , ;//X3_TITSPA //"Bloqueado?"
						STR1222 , ;//X3_TITENG //"Bloqueado?"
						STR1223 , ;//X3_DESCRIC //"Registro bloqueado"
						STR1223 , ;//X3_DESCSPA //"Registro bloqueado"
						STR1223 , ;//X3_DESCENG //"Registro bloqueado"
						"" , "" , X3_EMUSO_USADO , "'2'" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0073 , ;//X3_CBOX ## "1=Sim;2=Nao"
						STR0073 , ;//X3_CBOXSPA ## "1=Sim;2=Nao"
						STR0073 , ;//X3_CBOXENG ## "1=Sim;2=Nao"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	//Classes
	aAdd( aSX3 , { "TG4" , "01" , "TG4_FILIAL" , "C" , nTamFil , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG4" , "02" , "TG4_CODCLA" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0063 , ;//X3_TITULO //"Classe"
						STR0063 , ;//X3_TITSPA //"Classe"
						STR0063 , ;//X3_TITENG //"Classe"
						STR0064 , ;//X3_DESCRIC //"Código da Classe"
						STR0064 , ;//X3_DESCSPA //"Código da Classe"
						STR0064 , ;//X3_DESCENG //"Código da Classe"
						"@!" , "EXISTCHAV( 'TG4' , M->TG4_CODCLA ) .AND. FREEFORUSE( 'TG4' )" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG4" , "03" , "TG4_DESCRI" , "C" , 40 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0065 , ;//X3_TITULO //"Desc. Classe"
						STR0065 , ;//X3_TITSPA //"Desc. Classe"
						STR0065 , ;//X3_TITENG //"Desc. Classe"
						STR0066 , ;//X3_DESCRIC //"Descricao da Classe"
						STR0066 , ;//X3_DESCSPA //"Descricao da Classe"
						STR0066 , ;//X3_DESCENG //"Descricao da Classe"
						"@!" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG4" , "04" , "TG4_LIMMIN" , "N" , 9 , 2 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0067 , ;//X3_TITULO //"Peso Minimo"
						STR0067 , ;//X3_TITSPA //"Peso Minimo"
						STR0067 , ;//X3_TITENG //"Peso Minimo"
						STR0068 , ;//X3_DESCRIC //"Peso min. p/ se enquadrar"
						STR0068 , ;//X3_DESCSPA //"Peso min. p/ se enquadrar"
						STR0068 , ;//X3_DESCENG //"Peso min. p/ se enquadrar"
						"@E 999,999.99" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG4" , "05" , "TG4_LIMMAX" , "N" , 9 , 2 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0069 , ;//X3_TITULO //"Peso Maximo"
						STR0069 , ;//X3_TITSPA //"Peso Maximo"
						STR0069 , ;//X3_TITENG //"Peso Maximo"
						STR0070 , ;//X3_DESCRIC //"Peso Max. p/ se enquadrar"
						STR0070 , ;//X3_DESCSPA //"Peso Max. p/ se enquadrar"
						STR0070 , ;//X3_DESCENG //"Peso Max. p/ se enquadrar"
						"@E 999,999.99" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG4" , "06" , "TG4_PLANAC" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0071 , ;//X3_TITULO //"Plano Ação?"
						STR0071 , ;//X3_TITSPA //"Plano Ação?"
						STR0071 , ;//X3_TITENG //"Plano Ação?"
						STR0072 , ;//X3_DESCRIC //"Necessita Plano Ação?"
						STR0072 , ;//X3_DESCSPA //"Necessita Plano Ação?"
						STR0072 , ;//X3_DESCENG //"Necessita Plano Ação?"
						"@!" , "Pertence( '12' )" , X3_EMUSO_USADO , "'2'" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0073 , ;//X3_CBOX //"1=Sim;2=Não"
						STR0073 , ;//X3_CBOXSPA //"1=Sim;2=Não"
						STR0073 , ;//X3_CBOXENG //"1=Sim;2=Não"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG4" , "07" , "TG4_PLANEM" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0074 , ;//X3_TITULO //"Plano Emerg?"
						STR0074 , ;//X3_TITSPA //"Plano Emerg?"
						STR0074 , ;//X3_TITENG //"Plano Emerg?"
						STR0075 , ;//X3_DESCRIC //"Necessita Plano Emerg?"
						STR0075 , ;//X3_DESCSPA //"Necessita Plano Emerg?"
						STR0075 , ;//X3_DESCENG //"Necessita Plano Emerg?"
						"@!" , "Pertence( '12' )" , X3_EMUSO_USADO , "'2'" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0073 , ;//X3_CBOX //"1=Sim;2=Não"
						STR0073 , ;//X3_CBOXSPA //"1=Sim;2=Não"
						STR0073 , ;//X3_CBOXENG //"1=Sim;2=Não"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG4" , "08" , "TG4_OBJETI" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0076 , ;//X3_TITULO //"Objetivo?"
						STR0076 , ;//X3_TITSPA //"Objetivo?"
						STR0076 , ;//X3_TITENG //"Objetivo?"
						STR0077 , ;//X3_DESCRIC //"Exibe Objetivo?"
						STR0077 , ;//X3_DESCSPA //"Exibe Objetivo?"
						STR0077 , ;//X3_DESCENG //"Exibe Objetivo?"
						"@!" , "Pertence( '12' )" , X3_EMUSO_USADO , "'2'" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0073 , ;//X3_CBOX //"1=Sim;2=Nao"
						STR0073 , ;//X3_CBOXSPA //"1=Sim;2=Nao"
						STR0073 , ;//X3_CBOXENG //"1=Sim;2=Nao"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG4" , "09" , "TG4_RISCO" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0079 , ;//X3_TITULO //"Gera Risco?"
						STR0079 , ;//X3_TITSPA //"Gera Risco?"
						STR0079 , ;//X3_TITENG //"Gera Risco?"
						STR0080 , ;//X3_DESCRIC //"Gera um Risco?"
						STR0080 , ;//X3_DESCSPA //"Gera um Risco?"
						STR0080 , ;//X3_DESCENG //"Gera um Risco?"
						"@!" , "Pertence( '12' )" , X3_EMUSO_USADO , "'2'" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0073 , ;//X3_CBOX //"1=Sim;2=Nao"
						STR0073 , ;//X3_CBOXSPA //"1=Sim;2=Nao"
						STR0073 , ;//X3_CBOXENG //"1=Sim;2=Nao"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG4" , "10" , "TG4_MONITO" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0081+"?" , ;//X3_TITULO //"Monit.?"
						STR0081+"?" , ;//X3_TITSPA //"Monit.?"
						STR0081+"?" , ;//X3_TITENG //"Monit.?"
						STR0082 , ;//X3_DESCRIC //"Necessita Monitoramento?"
						STR0082 , ;//X3_DESCSPA //"Necessita Monitoramento?"
						STR0082 , ;//X3_DESCENG //"Necessita Monitoramento?"
						"@!" , "Pertence( '12' )" , X3_EMUSO_USADO , "'2'" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0073 , ;//X3_CBOX //"1=Sim;2=Nao"
						STR0073 , ;//X3_CBOXSPA //"1=Sim;2=Nao"
						STR0073 , ;//X3_CBOXENG //"1=Sim;2=Nao"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
						
	aAdd( aSX3 , { "TG4" , "11" , "TG4_REAVAL" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR1224 , ;//X3_TITULO //"Reavaliação?"
						STR1224 , ;//X3_TITSPA //"Reavaliação?"
						STR1224 , ;//X3_TITENG //"Reavaliação?"
						STR1225 , ;//X3_DESCRIC //"Necessita Reavaliação?"
						STR1225 , ;//X3_DESCSPA //"Necessita Reavaliação?"
						STR1225 , ;//X3_DESCENG //"Necessita Reavaliação?"
						"@!" , "Pertence( '12' )" , X3_EMUSO_USADO , "'2'" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0073 , ;//X3_CBOX //"1=Sim;2=Nao"
						STR0073 , ;//X3_CBOXSPA //"1=Sim;2=Nao"
						STR0073 , ;//X3_CBOXENG //"1=Sim;2=Nao"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
																
	//Perigo x Avaliação
	aAdd( aSX3 , { "TG5" , "01" , "TG5_FILIAL" , "C" , nTamFil , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG5" , "02" , "TG5_CODPER" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0031 , ;//X3_TITULO //"Perigo"
						STR0031 , ;//X3_TITSPA //"Perigo"
						STR0031 , ;//X3_TITENG //"Perigo"
						STR0032 , ;//X3_DESCRIC //"Código do Perigo"
						STR0032 , ;//X3_DESCSPA //"Código do Perigo"
						STR0032 , ;//X3_DESCENG //"Código do Perigo"
						"@!" , "EXISTCPO( 'TG1' , M->TG5_CODPER )" , X3_NAOALTERA_USADO , "" , "TG1" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG5" , "03" , "TG5_CODAVA" , "C" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0056 , ;//X3_TITULO //"Avaliação"
						STR0056 , ;//X3_TITSPA //"Avaliação"
						STR0056 , ;//X3_TITENG //"Avaliação"
						STR0083 , ;//X3_DESCRIC //"Código da Avaliação"
						STR0083 , ;//X3_DESCSPA //"Código da Avaliação"
						STR0083 , ;//X3_DESCENG //"Código da Avaliação"
						"@!" , "EXISTCPO( 'TG2' , M->TG5_CODAVA )" , X3_NAOALTERA_USADO , "" , "TG2" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG5" , "04" , "TG5_CODOPC" , "C" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0084 , ;//X3_TITULO //"Opção"
						STR0084 , ;//X3_TITSPA //"Opção"
						STR0084 , ;//X3_TITENG //"Opção"
						STR0085 , ;//X3_DESCRIC //"Código da Opção"
						STR0085 , ;//X3_DESCSPA //"Código da Opção"
						STR0085 , ;//X3_DESCENG //"Código da Opção"
						"@!" , "" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG5" , "05" , "TG5_DTRESU" , "D" , 8 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0086 , ;//X3_TITULO //"Data Result."
						STR0086 , ;//X3_TITSPA //"Data Result."
						STR0086 , ;//X3_TITENG //"Data Result."
						STR0087 , ;//X3_DESCRIC //"Data do Resultado"
						STR0087 , ;//X3_DESCSPA //"Data do Resultado"
						STR0087 , ;//X3_DESCENG //"Data do Resultado"
						"99/99/9999" , "" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG5" , "06" , "TG5_PESO" , "N" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0055 , ;//X3_TITULO //"Peso"
						STR0055 , ;//X3_TITSPA //"Peso"
						STR0055 , ;//X3_TITENG //"Peso"
						STR0055 , ;//X3_DESCRIC //"Peso"
						STR0055 , ;//X3_DESCSPA //"Peso"
						STR0055 , ;//X3_DESCENG //"Peso"
						"@E 999" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG5" , "07" , "TG5_RESULT" , "N" , 5 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0088 , ;//X3_TITULO //"Resultado"
						STR0088 , ;//X3_TITSPA //"Resultado"
						STR0088 , ;//X3_TITENG //"Resultado"
						STR0089 , ;//X3_DESCRIC //"Resultado da Avaliacao"
						STR0089 , ;//X3_DESCSPA //"Resultado da Avaliacao"
						STR0089 , ;//X3_DESCENG //"Resultado da Avaliacao"
						"@E 99,999" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	
	//Analise de Risco
	aAdd( aSX3 , { "TG6" , "01" , "TG6_FILIAL" , "C" , nTamFil , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG6" , "02" , "TG6_ORDEM" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0090 , ;//X3_TITULO //"Ordem"
						STR0090 , ;//X3_TITSPA //"Ordem"
						STR0090 , ;//X3_TITENG //"Ordem"
						STR0091 , ;//X3_DESCRIC //"N. Ordem"
						STR0091 , ;//X3_DESCSPA //"N. Ordem"
						STR0091 , ;//X3_DESCENG //"N. Ordem"
						"@!" , "" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "V" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG6" , "03" , "TG6_CODPER" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0031 , ;//X3_TITULO //"Perigo"
						STR0031 , ;//X3_TITSPA //"Perigo"
						STR0031 , ;//X3_TITENG //"Perigo"
						STR0032 , ;//X3_DESCRIC //"Código do Perigo"
						STR0032 , ;//X3_DESCSPA //"Código do Perigo"
						STR0032 , ;//X3_DESCENG //"Código do Perigo"
						"@!" , "ExistCpo( 'TG1' , M->TG6_CODPER )" , X3_NAOALTERA_USADO , "" , "TG1" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "S" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG6" , "04" , "TG6_NOMPER" , "C" , 40 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0092 , ;//X3_TITULO //"Nome Perigo"
						STR0092 , ;//X3_TITSPA //"Nome Perigo"
						STR0092 , ;//X3_TITENG //"Nome Perigo"
						STR0093 , ;//X3_DESCRIC //"Nome do Perigo"
						STR0093 , ;//X3_DESCSPA //"Nome do Perigo"
						STR0093 , ;//X3_DESCENG //"Nome do Perigo"
						"@S30" , "" , X3_EMUSO_USADO , "TG1->( vDisp( TG6->TG6_CODPER , 'TG1_DESCRI' ) )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"IF( TG1->( dbSeek( xFilial( 'TG1' ) + TG6->TG6_CODPER ) ) , TG1->TG1_DESCRI ,'')" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG6" , "05" , "TG6_CODDAN" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0008 , ;//X3_TITULO //"Dano"
						STR0008 , ;//X3_TITSPA //"Dano"
						STR0008 , ;//X3_TITENG //"Dano"
						STR0094 , ;//X3_DESCRIC //"Código do Dano"
						STR0094 , ;//X3_DESCSPA //"Código do Dano"
						STR0094 , ;//X3_DESCENG //"Código do Dano"
						"@!" , "ExistCpo('TG8' , M->TG6_CODDAN)" , X3_NAOALTERA_USADO , "" , "TG8" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "S" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG6" , "06" , "TG6_NOMDAN" , "C" , 40 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0095 , ;//X3_TITULO //"Nome Dano"
						STR0095 , ;//X3_TITSPA //"Nome Dano"
						STR0095 , ;//X3_TITENG //"Nome Dano"
						STR0096 , ;//X3_DESCRIC //"Nome do Dano"
						STR0096 , ;//X3_DESCSPA //"Nome do Dano"
						STR0096 , ;//X3_DESCENG //"Nome do Dano"
						"@S30" , "" , X3_EMUSO_USADO , "TG8->( vDisp( TG6->TG6_CODDAN , 'TG8_DESCRI' ) )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"IF( TG8->( dbSeek( xFilial( 'TG8' ) + TG6->TG6_CODDAN ) ) , TG8->TG8_DESCRI ,'')" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG6" , "07" , "TG6_CODCLA" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0063 , ;//X3_TITULO //"Classe"
						STR0063 , ;//X3_TITSPA //"Classe"
						STR0063 , ;//X3_TITENG //"Classe"
						STR0064 , ;//X3_DESCRIC //"Código da Classe"
						STR0064 , ;//X3_DESCSPA //"Código da Classe"
						STR0064 , ;//X3_DESCENG //"Código da Classe"
						"@!" , "ExistCpo( 'TG4' , M->TG4_CODCLA )" , X3_EMUSO_USADO , "" , "TG4" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "S" , "" , "N" , "V" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG6" , "08" , "TG6_NOMCLA" , "C" , 20 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0097 , ;//X3_TITULO //"Nome Classe"
						STR0097 , ;//X3_TITSPA //"Nome Classe"
						STR0097 , ;//X3_TITENG //"Nome Classe"
						STR0098 , ;//X3_DESCRIC //"Nome da Classe"
						STR0098 , ;//X3_DESCSPA //"Nome da Classe"
						STR0098 , ;//X3_DESCENG //"Nome da Classe"
						"@!" , "" , X3_EMUSO_USADO , "TG4->( vDisp( TG6->TG6_CODCLA , 'TG4_DESCRI' ) )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG6" , "09" , "TG6_CODEST" , "C" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0099 , ;//X3_TITULO //"Estrutura"
						STR0099 , ;//X3_TITSPA //"Estrutura"
						STR0099 , ;//X3_TITENG //"Estrutura"
						STR0100 , ;//X3_DESCRIC //"Código da Estrutura"
						STR0100 , ;//X3_DESCSPA //"Código da Estrutura"
						STR0100 , ;//X3_DESCENG //"Código da Estrutura"
						"@!" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG6" , "10" , "TG6_CODNIV" , "C" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0101 , ;//X3_TITULO //"Nível"
						STR0101 , ;//X3_TITSPA //"Nível"
						STR0101 , ;//X3_TITENG //"Nível"
						STR0102 , ;//X3_DESCRIC //"Código do Nível"
						STR0102 , ;//X3_DESCSPA //"Código do Nível"
						STR0102 , ;//X3_DESCENG //"Código do Nível"
						"@!" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG6" , "11" , "TG6_DESNIV" , "C" , 56 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0103 , ;//X3_TITULO //"Desc. Nível"
						STR0103 , ;//X3_TITSPA //"Desc. Nível"
						STR0103 , ;//X3_TITENG //"Desc. Nível"
						STR0104 , ;//X3_DESCRIC //"Descricao do Nível"
						STR0104 , ;//X3_DESCSPA //"Descricao do Nível"
						STR0104 , ;//X3_DESCENG //"Descricao do Nível"
						"@S30" , "" , X3_EMUSO_USADO , "" , "" , 0 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "S" , "V" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"NGSEEK( 'TAF' , '001' + TG6->TG6_CODNIV , 2 , 'TAF_NOMNIV' )" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG6" , "12" , "TG6_DTRESU" , "D" , 8 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0105 , ;//X3_TITULO //"Dt Resultado"
						STR0105 , ;//X3_TITSPA //"Dt Resultado"
						STR0105 , ;//X3_TITENG //"Dt Resultado"
						STR0087 , ;//X3_DESCRIC //"Data do Resultado"
						STR0087 , ;//X3_DESCSPA //"Data do Resultado"
						STR0087 , ;//X3_DESCENG //"Data do Resultado"
						"99/99/9999" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG6" , "13" , "TG6_DESCRI" , "M" , 80 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0106 , ;//X3_TITULO //"Observacao"
						STR0106 , ;//X3_TITSPA //"Observacao"
						STR0106 , ;//X3_TITENG //"Observacao"
						STR0107 , ;//X3_DESCRIC //"Observacao da Avaliacao"
						STR0107 , ;//X3_DESCSPA //"Observacao da Avaliacao"
						STR0107 , ;//X3_DESCENG //"Observacao da Avaliacao"
						"@!" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG6" , "14" , "TG6_DTFINA" , "D" , 8 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0108 , ;//X3_TITULO //"Data Final"
						STR0108 , ;//X3_TITSPA //"Data Final"
						STR0108 , ;//X3_TITENG //"Data Final"
						STR0109 , ;//X3_DESCRIC //"Data Final da Avaliacao"
						STR0109 , ;//X3_DESCSPA //"Data Final da Avaliacao"
						STR0109 , ;//X3_DESCENG //"Data Final da Avaliacao"
						"99/99/9999" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG6" , "15" , "TG6_SITUAC" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0118 , ;//X3_TITULO //"Situacao"
						STR0118 , ;//X3_TITSPA //"Situacao"
						STR0118 , ;//X3_TITENG //"Situacao"
						STR0119 , ;//X3_DESCRIC //"Situacao da Análise"
						STR0119 , ;//X3_DESCSPA //"Situacao da Análise"
						STR0119 , ;//X3_DESCENG //"Situacao da Análise"
						"@!" , "Pertence('1234567')" , X3_EMUSO_USADO , "" , "" , 0 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "R" , "A" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0120 , ;//X3_CBOX //"1=Aberto;2=Fechado;3=Fechado S/ Plano Ação;4=Fechado S/ Plano Emer.;5=Fechado duas ou +;6=Fechado S/ Objetivo;7=Fechado S/ Monit"
						STR0120 , ;//X3_CBOXSPA //"1=Aberto;2=Fechado;3=Fechado S/ Plano Ação;4=Fechado S/ Plano Emer.;5=Fechado duas ou +;6=Fechado S/ Objetivo;7=Fechado S/ Monit"
						STR0120 , ;//X3_CBOXENG //"1=Aberto;2=Fechado;3=Fechado S/ Plano Ação;4=Fechado S/ Plano Emer.;5=Fechado duas ou +;6=Fechado S/ Objetivo;7=Fechado S/ Monit"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG6" , "16" , "TG6_NUMRIS" , "C" , 9 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0121 , ;//X3_TITULO //"Num. Risco"
						STR0121 , ;//X3_TITSPA //"Num. Risco"
						STR0121 , ;//X3_TITENG //"Num. Risco"
						STR0122 , ;//X3_DESCRIC //"Número Risco"
						STR0122 , ;//X3_DESCSPA //"Número Risco"
						STR0122 , ;//X3_DESCENG //"Número Risco"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "TN0" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG6" , "17" , "TG6_REVISA" , "C" , 9 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR1255 , ;//X3_TITULO //"Revisão"
						STR1255 , ;//X3_TITSPA //"Revisão"
						STR1255 , ;//X3_TITENG //"Revisão"
						STR1255 , ;//X3_DESCRIC //"Revisão"
						STR1255 , ;//X3_DESCSPA //"Revisão"
						STR1255 , ;//X3_DESCENG //"Revisão"
						"@!" , "" , X3_EMUSO_USADO , "" , "TGP" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
						
	//Perigo x Avaliação
	aAdd( aSX3 , { "TG7" , "01" , "TG7_FILIAL" , "C" , nTamFil , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG7" , "02" , "TG7_CODAVA" , "C" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0056 , ;//X3_TITULO //"Avaliação"
						STR0056 , ;//X3_TITSPA //"Avaliação"
						STR0056 , ;//X3_TITENG //"Avaliação"
						STR0123 , ;//X3_DESCRIC //"Código Avaliação"
						STR0123 , ;//X3_DESCSPA //"Código Avaliação"
						STR0123 , ;//X3_DESCENG //"Código Avaliação"
						"@!" , "ExistCpo( 'TG2' , M->TG7_CODAVA )" , X3_NAOALTERA_USADO , "" , "TG2" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "S" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG7" , "03" , "TG7_NOMAVA" , "C" , 20 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0124 , ;//X3_TITULO //"Nome Aval."
						STR0124 , ;//X3_TITSPA //"Nome Aval."
						STR0124 , ;//X3_TITENG //"Nome Aval."
						STR0125 , ;//X3_DESCRIC //"Nome Avaliacao"
						STR0125 , ;//X3_DESCSPA //"Nome Avaliacao"
						STR0125 , ;//X3_DESCENG //"Nome Avaliacao"
						"@!" , "" , X3_EMUSO_USADO , "TG2->( vDisp( TG7->TG7_CODAVA , 'TG2_DESCRI' ) )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG7" , "04" , "TG7_CODOPC" , "C" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0084 , ;//X3_TITULO //"Opção"
						STR0084 , ;//X3_TITSPA //"Opção"
						STR0084 , ;//X3_TITENG //"Opção"
						STR0085 , ;//X3_DESCRIC //"Código da Opção"
						STR0085 , ;//X3_DESCSPA //"Código da Opção"
						STR0085 , ;//X3_DESCENG //"Código da Opção"
						"@!" , "" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG7" , "05" , "TG7_PESO" , "N" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0126 , ;//X3_TITULO //"Peso %"
						STR0126 , ;//X3_TITSPA //"Peso %"
						STR0126 , ;//X3_TITENG //"Peso %"
						STR0055 , ;//X3_DESCRIC //"Peso"
						STR0055 , ;//X3_DESCSPA //"Peso"
						STR0055 , ;//X3_DESCENG //"Peso"
						"@E 999" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "V" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG7" , "06" , "TG7_INDICA" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0127 , ;//X3_TITULO //"Indicação"
						STR0127 , ;//X3_TITSPA //"Indicação"
						STR0127 , ;//X3_TITENG //"Indicação"
						STR0128 , ;//X3_DESCRIC //"Indicação da Avaliacao"
						STR0128 , ;//X3_DESCSPA //"Indicação da Avaliacao"
						STR0128 , ;//X3_DESCENG //"Indicação da Avaliacao"
						"@!" , "PERTENCE('12')" , X3_EMUSO_USADO , "IF( INCLUI , '1' , M->TG7_INDICA )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG7" , "07" , "TG7_ORDEM" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0091 , ;//X3_TITULO //"N. Ordem"
						STR0091 , ;//X3_TITSPA //"N. Ordem"
						STR0091 , ;//X3_TITENG //"N. Ordem"
						STR0129 , ;//X3_DESCRIC //"Número da Ordem"
						STR0129 , ;//X3_DESCSPA //"Número da Ordem"
						STR0129 , ;//X3_DESCENG //"Número da Ordem"
						"@!" , "" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "V" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	
	aAdd( aSX3 , { "TG7" , "08" , "TG7_OK" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR1226 , ;//X3_TITULO //"Marcado?"
						STR1226 , ;//X3_TITSPA //"Marcado?"
						STR1226 , ;//X3_TITENG //"Marcado?"
						STR1227 , ;//X3_DESCRIC //"Registro Marcado"
						STR1227 , ;//X3_DESCSPA //"Registro Marcado"
						STR1227 , ;//X3_DESCENG //"Registro Marcado"
						"" , "" , X3_EMUSO_USADO , "'2'" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0073 , ;//X3_CBOX ##//"1=Sim;2=Não"
						STR0073 , ;//X3_CBOXSPA ##//"1=Sim;2=Não"
						STR0073 , ;//X3_CBOXENG ##//"1=Sim;2=Não"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL

	//Dano
	aAdd( aSX3 , { "TG8" , "01" , "TG8_FILIAL" , "C" , nTamFil , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG8" , "02" , "TG8_CODDAN" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0008 , ;//X3_TITULO //"Dano"
						STR0008 , ;//X3_TITSPA //"Dano"
						STR0008 , ;//X3_TITENG //"Dano"
						STR0094 , ;//X3_DESCRIC //"Código do Dano"
						STR0094 , ;//X3_DESCSPA //"Código do Dano"
						STR0094 , ;//X3_DESCENG //"Código do Dano"
						"@!" , "ExistChav( 'TG8' , M->TG8_CODDAN ) .and. FreeForUse( 'TG8' )" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG8" , "03" , "TG8_DESCRI" , "C" , 40 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0130 , ;//X3_TITULO //"Descriçao"
						STR0130 , ;//X3_TITSPA //"Descriçao"
						STR0130 , ;//X3_TITENG //"Descriçao"
						STR0131 , ;//X3_DESCRIC //"Descriçao do Dano"
						STR0131 , ;//X3_DESCSPA //"Descriçao do Dano"
						STR0131 , ;//X3_DESCENG //"Descriçao do Dano"
						"@!" , "" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG8" , "04" , "TG8_OBSERV" , "M" , 10 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0044 , ;//X3_TITULO //"Observações"
						STR0044 , ;//X3_TITSPA //"Observações"
						STR0044 , ;//X3_TITENG //"Observações"
						STR0132 , ;//X3_DESCRIC //"Observações do Dano"
						STR0132 , ;//X3_DESCSPA //"Observações do Dano"
						STR0132 , ;//X3_DESCENG //"Observações do Dano"
						"" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	
	//Perigo x Area
	aAdd( aSX3 , { "TG9" , "01" , "TG9_FILIAL" , "C" , nTamFil , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG9" , "02" , "TG9_CODPER" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0031 , ;//X3_TITULO //"Perigo"
						STR0031 , ;//X3_TITSPA //"Perigo"
						STR0031 , ;//X3_TITENG //"Perigo"
						STR0032 , ;//X3_DESCRIC //"Código do Perigo"
						STR0032 , ;//X3_DESCSPA //"Código do Perigo"
						STR0032 , ;//X3_DESCENG //"Código do Perigo"
						"@!" , "EXISTCPO( 'TG1' , M->TG9_CODPER )" , X3_NAOALTERA_USADO , "" , "TG1" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG9" , "03" , "TG9_CODEST" , "C" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0099 , ;//X3_TITULO //"Estrutura"
						STR0099 , ;//X3_TITSPA //"Estrutura"
						STR0099 , ;//X3_TITENG //"Estrutura"
						STR0100 , ;//X3_DESCRIC //"Código da Estrutura"
						STR0100 , ;//X3_DESCSPA //"Código da Estrutura"
						STR0100 , ;//X3_DESCENG //"Código da Estrutura"
						"@!" , "EXISTCPO( 'TAF' , M->TG9_CODEST )" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG9" , "04" , "TG9_CODNIV" , "C" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0101 , ;//X3_TITULO //"Nível"
						STR0101 , ;//X3_TITSPA //"Nível"
						STR0101 , ;//X3_TITENG //"Nível"
						STR0102 , ;//X3_DESCRIC //"Código do Nível"
						STR0102 , ;//X3_DESCSPA //"Código do Nível"
						STR0102 , ;//X3_DESCENG //"Código do Nível"
						"@!" , "" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TG9" , "05" , "TG9_NIVSUP" , "C" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0133 , ;//X3_TITULO //"Niv.Superior"
						STR0133 , ;//X3_TITSPA //"Niv.Superior"
						STR0133 , ;//X3_TITENG //"Niv.Superior"
						STR0134 , ;//X3_DESCRIC //"Nível Superior"
						STR0134 , ;//X3_DESCSPA //"Nível Superior"
						STR0134 , ;//X3_DESCENG //"Nível Superior"
						"@!" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	
	//Dano x Requisito
	aAdd( aSX3 , { "TGA" , "01" , "TGA_FILIAL" , "C" , nTamFil , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGA" , "02" , "TGA_CODDAN" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0008 , ;//X3_TITULO //"Dano"
						STR0008 , ;//X3_TITSPA //"Dano"
						STR0008 , ;//X3_TITENG //"Dano"
						STR0094 , ;//X3_DESCRIC //"Código do Dano"
						STR0094 , ;//X3_DESCSPA //"Código do Dano"
						STR0094 , ;//X3_DESCENG //"Código do Dano"
						"@!" , "ExistCpo( 'TG8' , M->TGA_CODDAN )" , X3_NAOALTERA_USADO , "" , "TG8" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGA" , "03" , "TGA_CODLEG" , "C" , 12 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0135 , ;//X3_TITULO //"Requisitos"
						STR0135 , ;//X3_TITSPA //"Requisitos"
						STR0135 , ;//X3_TITENG //"Requisitos"
						STR0136 , ;//X3_DESCRIC //"Código da Legislação"
						STR0136 , ;//X3_DESCSPA //"Código da Legislação"
						STR0136 , ;//X3_DESCENG //"Código da Legislação"
						"@!" , "ExistCpo( 'TA0' , M->TGA_CODLEG )" , X3_NAOALTERA_USADO , "" , "TA0" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "S" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGA" , "04" , "TGA_EMENTA" , "C" , 80 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0137 , ;//X3_TITULO //"Ementa"
						STR0137 , ;//X3_TITSPA //"Ementa"
						STR0137 , ;//X3_TITENG //"Ementa"
						STR0138 , ;//X3_DESCRIC //"Ementa da Legislacao"
						STR0138 , ;//X3_DESCSPA //"Ementa da Legislacao"
						STR0138 , ;//X3_DESCENG //"Ementa da Legislacao"
						"@!" , "" , X3_EMUSO_USADO , "IF( INCLUI , ' ' , POSICIONE( 'TA0' ,  1 ,  xFilial( 'TA0' ) + TGA->TGA_CODLEG ,  'TA0_EMENTA' ) )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "V" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"IF( TA0->( dbSeek( xFilial( 'TA0' + TGA->TGA_CODLEG ) ) ) , TA0->TA0_EMENTA ,'')" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	
	//Perigo x Requisito
	aAdd( aSX3 , { "TGB" , "01" , "TGB_FILIAL" , "C" , nTamFil , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGB" , "02" , "TGB_CODPER" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0031 , ;//X3_TITULO //"Perigo"
						STR0031 , ;//X3_TITSPA //"Perigo"
						STR0031 , ;//X3_TITENG //"Perigo"
						STR0032 , ;//X3_DESCRIC //"Código do Perigo"
						STR0032 , ;//X3_DESCSPA //"Código do Perigo"
						STR0032 , ;//X3_DESCENG //"Código do Perigo"
						"@!" , "ExistCpo( 'TG1' , M->TGB_CODPER )" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGB" , "03" , "TGB_CODLEG" , "C" , 12 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0135 , ;//X3_TITULO //"Requisitos"
						STR0135 , ;//X3_TITSPA //"Requisitos"
						STR0135 , ;//X3_TITENG //"Requisitos"
						STR0136 , ;//X3_DESCRIC //"Código da Legislação"
						STR0136 , ;//X3_DESCSPA //"Código da Legislação"
						STR0136 , ;//X3_DESCENG //"Código da Legislação"
						"@!" , "ExistCpo( 'TA0' , M->TGB_CODLEG )" , X3_NAOALTERA_USADO , "" , "TA0" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "S" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGB" , "04" , "TGB_EMENTA" , "C" , 80 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0137 , ;//X3_TITULO //"Ementa"
						STR0137 , ;//X3_TITSPA //"Ementa"
						STR0137 , ;//X3_TITENG //"Ementa"
						STR0138 , ;//X3_DESCRIC //"Ementa da Legislacao"
						STR0138 , ;//X3_DESCSPA //"Ementa da Legislacao"
						STR0138 , ;//X3_DESCENG //"Ementa da Legislacao"
						"@!" , "" , X3_EMUSO_USADO , "MDT853Em()" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "V" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"IF( TA0->( dbSeek( xFilial( 'TA0' + TGB->TGB_CODLEG ) ) ) , TA0->TA0_EMENTA ,'')" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	
	//Pessoas Expostas ao Dano TGC - TAN
	aAdd( aSX3 , {"TGC" , "01" , "TGC_FILIAL" , "C" , nTamFil , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , {"TGC" , "02" , "TGC_ORDEM" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0090 , ;//X3_TITULO //"Ordem"
						STR0090 , ;//X3_TITSPA //"Ordem"
						STR0090 , ;//X3_TITENG //"Ordem"
						STR0090 , ;//X3_DESCRIC //"Ordem"
						STR0090 , ;//X3_DESCSPA //"Ordem"
						STR0090 , ;//X3_DESCENG //"Ordem"
						"@!" , "" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , {"TGC" , "03" , "TGC_CODFUN" , "C" , 5 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0139 , ;//X3_TITULO //"Função"
						STR0139 , ;//X3_TITSPA //"Função"
						STR0139 , ;//X3_TITENG //"Função"
						STR0140 , ;//X3_DESCRIC //"Código da Função"
						STR0140 , ;//X3_DESCSPA //"Código da Função"
						STR0140 , ;//X3_DESCENG //"Código da Função"
						"@!" , "" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "051" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , {"TGC" , "04" , "TGC_MAT" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0141 , ;//X3_TITULO //"Mat. Funcion"
						STR0141 , ;//X3_TITSPA //"Mat. Funcion"
						STR0141 , ;//X3_TITENG //"Mat. Funcion"
						STR0142 , ;//X3_DESCRIC //"Matricula do Funcionario"
						STR0142 , ;//X3_DESCSPA //"Matricula do Funcionario"
						STR0142 , ;//X3_DESCENG //"Matricula do Funcionario"
						"@!" , "" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL

	//Histórico de Avaliações TGD - TAO
	aAdd( aSX3 , { "TGD" , "01" , "TGD_FILIAL" , "C" , nTamFil , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGD" , "02" , "TGD_CODHIS" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0090 , ;//X3_TITULO //"Ordem"
						STR0090 , ;//X3_TITSPA //"Ordem"
						STR0090 , ;//X3_TITENG //"Ordem"
						STR0091 , ;//X3_DESCRIC //"N. Ordem"
						STR0091 , ;//X3_DESCSPA //"N. Ordem"
						STR0091 , ;//X3_DESCENG //"N. Ordem"
						"@!" , "" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "V" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGD" , "03" , "TGD_CODPER" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0031 , ;//X3_TITULO //"Perigo"
						STR0031 , ;//X3_TITSPA //"Perigo"
						STR0031 , ;//X3_TITENG //"Perigo"
						STR0032 , ;//X3_DESCRIC //"Código do Perigo"
						STR0032 , ;//X3_DESCSPA //"Código do Perigo"
						STR0032 , ;//X3_DESCENG //"Código do Perigo"
						"@!" , "ExistCpo( 'TG1' , M->TGD_CODPER )" , X3_NAOALTERA_USADO , "" , "TG1" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "S" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGD" , "04" , "TGD_NOMPER" , "C" , 40 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0092 , ;//X3_TITULO //"Nome Perigo"
						STR0092 , ;//X3_TITSPA //"Nome Perigo"
						STR0092 , ;//X3_TITENG //"Nome Perigo"
						STR0093 , ;//X3_DESCRIC //"Nome do Perigo"
						STR0093 , ;//X3_DESCSPA //"Nome do Perigo"
						STR0093 , ;//X3_DESCENG //"Nome do Perigo"
						"@S30" , "" , X3_EMUSO_USADO , "TG1->( vDisp( TGD->TGD_CODPER , 'TG1_DESCRI' ) )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"IF( TG1->( dbSeek( xFilial( 'TG1' ) + TGD->TGD_CODPER ) ) , TG1->TG1_DESCRI ,'')" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGD" , "05" , "TGD_CODDAN" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0008 , ;//X3_TITULO //"Dano"
						STR0008 , ;//X3_TITSPA //"Dano"
						STR0008 , ;//X3_TITENG //"Dano"
						STR0094 , ;//X3_DESCRIC //"Código do Dano"
						STR0094 , ;//X3_DESCSPA //"Código do Dano"
						STR0094 , ;//X3_DESCENG //"Código do Dano"
						"@!" , "ExistCpo('TG8' , M->TGD_CODDAN)" , X3_NAOALTERA_USADO , "" , "TG8" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "S" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGD" , "06" , "TGD_NOMDAN" , "C" , 40 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0095 , ;//X3_TITULO //"Nome Dano"
						STR0095 , ;//X3_TITSPA //"Nome Dano"
						STR0095 , ;//X3_TITENG //"Nome Dano"
						STR0096 , ;//X3_DESCRIC //"Nome do Dano"
						STR0096 , ;//X3_DESCSPA //"Nome do Dano"
						STR0096 , ;//X3_DESCENG //"Nome do Dano"
						"@S30" , "" , X3_EMUSO_USADO , "TG8->( vDisp( TGD->TGD_CODDAN , 'TG8_DESCRI' ) )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"IF( TG8->( dbSeek( xFilial( 'TG8' ) + TGD->TGD_CODDAN ) ) , TG8->TG8_DESCRI ,'')" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGD" , "07" , "TGD_CODCLA" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0063 , ;//X3_TITULO //"Classe"
						STR0063 , ;//X3_TITSPA //"Classe"
						STR0063 , ;//X3_TITENG //"Classe"
						STR0064 , ;//X3_DESCRIC //"Código da Classe"
						STR0064 , ;//X3_DESCSPA //"Código da Classe"
						STR0064 , ;//X3_DESCENG //"Código da Classe"
						"@!" , "ExistCpo( 'TG4' , M->TG4_CODCLA )" , X3_EMUSO_USADO , "" , "TG4" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "S" , "" , "N" , "V" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGD" , "08" , "TGD_NOMCLA" , "C" , 20 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0097 , ;//X3_TITULO //"Nome Classe"
						STR0097 , ;//X3_TITSPA //"Nome Classe"
						STR0097 , ;//X3_TITENG //"Nome Classe"
						STR0098 , ;//X3_DESCRIC //"Nome da Classe"
						STR0098 , ;//X3_DESCSPA //"Nome da Classe"
						STR0098 , ;//X3_DESCENG //"Nome da Classe"
						"@!" , "" , X3_EMUSO_USADO , "TG4->( vDisp( TGD->TGD_CODCLA , 'TG4_DESCRI' ) )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGD" , "09" , "TGD_CODEST" , "C" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0099 , ;//X3_TITULO //"Estrutura"
						STR0099 , ;//X3_TITSPA //"Estrutura"
						STR0099 , ;//X3_TITENG //"Estrutura"
						STR0100 , ;//X3_DESCRIC //"Código da Estrutura"
						STR0100 , ;//X3_DESCSPA //"Código da Estrutura"
						STR0100 , ;//X3_DESCENG //"Código da Estrutura"
						"@!" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGD" , "10" , "TGD_CODNIV" , "C" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0101 , ;//X3_TITULO //"Nível"
						STR0101 , ;//X3_TITSPA //"Nível"
						STR0101 , ;//X3_TITENG //"Nível"
						STR0102 , ;//X3_DESCRIC //"Código do Nível"
						STR0102 , ;//X3_DESCSPA //"Código do Nível"
						STR0102 , ;//X3_DESCENG //"Código do Nível"
						"@!" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGD" , "11" , "TGD_DESNIV" , "C" , 56 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0103 , ;//X3_TITULO //"Desc. Nível"
						STR0103 , ;//X3_TITSPA //"Desc. Nível"
						STR0103 , ;//X3_TITENG //"Desc. Nível"
						STR0104 , ;//X3_DESCRIC //"Descricao do Nível"
						STR0104 , ;//X3_DESCSPA //"Descricao do Nível"
						STR0104 , ;//X3_DESCENG //"Descricao do Nível"
						"@S30" , "" , X3_EMUSO_USADO , "" , "" , 0 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "S" , "V" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"NGSEEK( 'TAF' , '001' + TGD->TGD_CODNIV , 2 , 'TAF_NOMNIV' )" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGD" , "12" , "TGD_ORDEM" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0090 , ;//X3_TITULO //"Ordem"
						STR0090 , ;//X3_TITSPA //"Ordem"
						STR0090 , ;//X3_TITENG //"Ordem"
						STR0091 , ;//X3_DESCRIC //"N. Ordem"
						STR0091 , ;//X3_DESCSPA //"N. Ordem"
						STR0091 , ;//X3_DESCENG //"N. Ordem"
						"@!" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "V" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGD" , "13" , "TGD_DTRESU" , "D" , 8 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0105 , ;//X3_TITULO //"Dt Resultado"
						STR0105 , ;//X3_TITSPA //"Dt Resultado"
						STR0105 , ;//X3_TITENG //"Dt Resultado"
						STR0087 , ;//X3_DESCRIC //"Data do Resultado"
						STR0087 , ;//X3_DESCSPA //"Data do Resultado"
						STR0087 , ;//X3_DESCENG //"Data do Resultado"
						"99/99/9999" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGD" , "14" , "TGD_DESCRI" , "M" , 80 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0106 , ;//X3_TITULO //"Observacao"
						STR0106 , ;//X3_TITSPA //"Observacao"
						STR0106 , ;//X3_TITENG //"Observacao"
						STR0107 , ;//X3_DESCRIC //"Observacao da Avaliacao"
						STR0107 , ;//X3_DESCSPA //"Observacao da Avaliacao"
						STR0107 , ;//X3_DESCENG //"Observacao da Avaliacao"
						"@!" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGD" , "15" , "TGD_DTFINA" , "D" , 8 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0108 , ;//X3_TITULO //"Data Final"
						STR0108 , ;//X3_TITSPA //"Data Final"
						STR0108 , ;//X3_TITENG //"Data Final"
						STR0109 , ;//X3_DESCRIC //"Data Final da Avaliacao"
						STR0109 , ;//X3_DESCSPA //"Data Final da Avaliacao"
						STR0109 , ;//X3_DESCENG //"Data Final da Avaliacao"
						"99/99/9999" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGD" , "16" , "TGD_SITUAC" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0118 , ;//X3_TITULO //"Situacao"
						STR0118 , ;//X3_TITSPA //"Situacao"
						STR0118 , ;//X3_TITENG //"Situacao"
						STR0119 , ;//X3_DESCRIC //"Situacao da Análise"
						STR0119 , ;//X3_DESCSPA //"Situacao da Análise"
						STR0119 , ;//X3_DESCENG //"Situacao da Análise"
						"@!" , "Pertence('1234567')" , X3_EMUSO_USADO , "" , "" , 0 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0120 , ;//X3_CBOX //"1=Aberto;2=Fechado;3=Fechado S/ Plano Ação;4=Fechado S/ Plano Emer.;5=Fechado duas ou +;6=Fechado S/ Objetivo;7=Fechado S/ Monit"
						STR0120 , ;//X3_CBOXSPA //"1=Aberto;2=Fechado;3=Fechado S/ Plano Ação;4=Fechado S/ Plano Emer.;5=Fechado duas ou +;6=Fechado S/ Objetivo;7=Fechado S/ Monit"
						STR0120 , ;//X3_CBOXENG //"1=Aberto;2=Fechado;3=Fechado S/ Plano Ação;4=Fechado S/ Plano Emer.;5=Fechado duas ou +;6=Fechado S/ Objetivo;7=Fechado S/ Monit"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGD" , "17" , "TGD_NUMRIS" , "C" , 9 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0121 , ;//X3_TITULO //"Num. Risco"
						STR0121 , ;//X3_TITSPA //"Num. Risco"
						STR0121 , ;//X3_TITENG //"Num. Risco"
						STR0122 , ;//X3_DESCRIC //"Número Risco"
						STR0122 , ;//X3_DESCSPA //"Número Risco"
						STR0122 , ;//X3_DESCENG //"Número Risco"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "TN0" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
		aAdd( aSX3 , { "TGD" , "18" , "TGD_REAVAL" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0090+" "+STR1256 , ;//X3_TITULO //"Ordem"###"Reavaliação" 
						STR0090+" "+STR1256 , ;//X3_TITSPA //"Ordem"###"Reavaliação" 
						STR0090+" "+STR1256 , ;//X3_TITENG //"Ordem"###"Reavaliação" 
						STR0091+" "+STR1256 , ;//X3_DESCRIC //"N. Ordem"###"Reavaliação" 
						STR0091+" "+STR1256 , ;//X3_DESCSPA //"N. Ordem"###"Reavaliação" 
						STR0091+" "+STR1256 , ;//X3_DESCENG //"N. Ordem"###"Reavaliação" 
						"@!" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "V" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL					
		aAdd( aSX3 , { "TGD" , "19" , "TGD_REVISA" , "C" , 9 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR1255 , ;//X3_TITULO //"Revisão"
						STR1255 , ;//X3_TITSPA //"Revisão"
						STR1255 , ;//X3_TITENG //"Revisão"
						STR1255 , ;//X3_DESCRIC //"Revisão"
						STR1255 , ;//X3_DESCSPA //"Revisão"
						STR1255 , ;//X3_DESCENG //"Revisão"
						"@!" , "" , X3_EMUSO_USADO , "" , "TGP" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
						
	//Histórico Critérios Avaliação TGE - TAP
	aAdd( aSX3 , { "TGE" , "01" , "TGE_FILIAL" , "C" , 2 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGE" , "02" , "TGE_CODHIS" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0143 , ;//X3_TITULO //"Histórico"
						STR0143 , ;//X3_TITSPA //"Histórico"
						STR0143 , ;//X3_TITENG //"Histórico"
						STR0144 , ;//X3_DESCRIC //"Código do Histórico"
						STR0144 , ;//X3_DESCSPA //"Código do Histórico"
						STR0144 , ;//X3_DESCENG //"Código do Histórico"
						"@!" , "" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGE" , "03" , "TGE_ORDEM" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0090 , ;//X3_TITULO //"Ordem"
						STR0090 , ;//X3_TITSPA //"Ordem"
						STR0090 , ;//X3_TITENG //"Ordem"
						STR0145 , ;//X3_DESCRIC //"Ordem da Avaliação"
						STR0145 , ;//X3_DESCSPA //"Ordem da Avaliação"
						STR0145 , ;//X3_DESCENG //"Ordem da Avaliação"
						"@!" , "" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , ""})//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGE" , "04" , "TGE_CODAVA" , "C" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0056 , ;//X3_TITULO //"Avaliação"
						STR0056 , ;//X3_TITSPA //"Avaliação"
						STR0056 , ;//X3_TITENG //"Avaliação"
						STR0083 , ;//X3_DESCRIC //"Código da Avaliação"
						STR0083 , ;//X3_DESCSPA //"Código da Avaliação"
						STR0083 , ;//X3_DESCENG //"Código da Avaliação"
						"@!" , "" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , ""})//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGE" , "05" , "TGE_CODOPC" , "C" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0084 , ;//X3_TITULO //"Opção"
						STR0084 , ;//X3_TITSPA //"Opção"
						STR0084 , ;//X3_TITENG //"Opção"
						STR0085 , ;//X3_DESCRIC //"Código da Opção"
						STR0085 , ;//X3_DESCSPA //"Código da Opção"
						STR0085 , ;//X3_DESCENG //"Código da Opção"
						"@!" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , ""})//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGE" , "06" , "TGE_INDICA" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0146 , ;//X3_TITULO //"Indicacao"
						STR0146 , ;//X3_TITSPA //"Indicacao"
						STR0146 , ;//X3_TITENG //"Indicacao"
						STR0147 , ;//X3_DESCRIC //"Indicacao da Avaliacao"
						STR0147 , ;//X3_DESCSPA //"Indicacao da Avaliacao"
						STR0147 , ;//X3_DESCENG //"Indicacao da Avaliacao"
						"@!" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , ""})//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGE" , "07" , "TGE_PESO" , "N" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0126 , ;//X3_TITULO //"Peso %"
						STR0126 , ;//X3_TITSPA //"Peso %"
						STR0126 , ;//X3_TITENG //"Peso %"
						STR0126 , ;//X3_DESCRIC //"Peso %"
						STR0126 , ;//X3_DESCSPA //"Peso %"
						STR0126 , ;//X3_DESCENG //"Peso %"
						"@E 999" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , ""})	//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL

	aAdd( aSX3 , { "TGE" , "08" , "TGE_OK" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR1226 , ;//X3_TITULO //"Marcado?"
						STR1226 , ;//X3_TITSPA //"Marcado?"
						STR1226, ;//X3_TITENG //"Marcado?"
						STR1227 , ;//X3_DESCRIC //"Registro Marcado"
						STR1227 , ;//X3_DESCSPA //"Registro Marcado"
						STR1227 , ;//X3_DESCENG //"Registro Marcado"
						"" , "" , X3_EMUSO_USADO , "2" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0073 , ;//X3_CBOX ##//"1=Sim;2=Não"
						STR0073 , ;//X3_CBOXSPA ##//"1=Sim;2=Não"
						STR0073 , ;//X3_CBOXENG ##//"1=Sim;2=Não"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL				
	
	//Novas Tabelas de Multiplo Relacionamento
	//Planos de Ação da Análise TGF
	aAdd( aSX3 , { "TGF" , "01" , "TGF_FILIAL" , "C" , nTamFil , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGF" , "02" , "TGF_ANALIS" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0148 , ;//X3_TITULO //"Análise"
						STR0148 , ;//X3_TITSPA //"Análise"
						STR0148 , ;//X3_TITENG //"Análise"
						STR0149 , ;//X3_DESCRIC //"Análise Preliminar"
						STR0149 , ;//X3_DESCSPA //"Análise Preliminar"
						STR0149 , ;//X3_DESCENG //"Análise Preliminar"
						"@!" , "ExistCPO( 'TG6' , M->TGF_ANALIS )" , X3_NAOALTERA_USADO , "" , "TG6" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGF" , "03" , "TGF_CODPLA" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0150 , ;//X3_TITULO //"Plano Ação"
						STR0150 , ;//X3_TITSPA //"Plano Ação"
						STR0150 , ;//X3_TITENG //"Plano Ação"
						STR0150 , ;//X3_DESCRIC //"Plano Ação"
						STR0150 , ;//X3_DESCSPA //"Plano Ação"
						STR0150 , ;//X3_DESCENG //"Plano Ação"
						"@!" , "ExistCPO( 'TAA' , M->TGF_CODPLA ) .AND. MDT855VLRE( 'TGF' )" , X3_EMUSO_USADO , "" , "TAA" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "S" , "S" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGF" , "04" , "TGF_DESCRI" , "C" , 40 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0033 , ;//X3_TITULO //"Descrição"
						STR0033 , ;//X3_TITSPA //"Descrição"
						STR0033 , ;//X3_TITENG //"Descrição"
						STR0151 , ;//X3_DESCRIC //"Descrição do Plano"
						STR0151 , ;//X3_DESCSPA //"Descrição do Plano"
						STR0151 , ;//X3_DESCENG //"Descrição do Plano"
						"@!" , "" , X3_EMUSO_USADO , "If( INCLUI , '' , NGSEEK( 'TAA' , TGF->TGF_CODPLA , 1 , 'TAA_NOME' ) )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "V" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGF" , "05" , "TGF_DTIMPL" , "D" , 8 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0152 , ;//X3_TITULO //"Dt. Implant."
						STR0152 , ;//X3_TITSPA //"Dt. Implant."
						STR0152 , ;//X3_TITENG //"Dt. Implant."
						STR0153 , ;//X3_DESCRIC //"Data da Implantação"
						STR0153 , ;//X3_DESCSPA //"Data da Implantação"
						STR0153 , ;//X3_DESCENG //"Data da Implantação"
						"@!" , "" , X3_EMUSO_USADO , "If( INCLUI , '' , NGSEEK( 'TAA' , TGF->TGF_CODPLA , 1 , 'TAA_DTIMPL' ) )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "V" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGF" , "06" , "TGF_PRIORI" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR1228 , ;//X3_TITULO  //"Priorização"
						STR1228 , ;//X3_TITSPA  //"Priorização"
						STR1228 , ;//X3_TITENG  //"Priorização"
						STR1228 , ;//X3_DESCRIC //"Priorização"
						STR1228 , ;//X3_DESCSPA //"Priorização"
						STR1228 , ;//X3_DESCENG //"Priorização"
						"@!" , "" , X3_EMUSO_USADO , "'1'" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR1229 , ;//X3_CBOX //"1=Eliminação;2=Substituição;3=Controle de Engenharia;4=Sinalização Alerta;5=Controles Administrativos;6=EPI"
						STR1229 , ;//X3_CBOXSPA
						STR1229 , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
						
	//Planos Emergenciais TGG
	aAdd( aSX3 , { "TGG" , "01" , "TGG_FILIAL" , "C" , nTamFil , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGG" , "02" , "TGG_ANALIS" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0148 , ;//X3_TITULO //"Análise"
						STR0148 , ;//X3_TITSPA //"Análise"
						STR0148 , ;//X3_TITENG //"Análise"
						STR0149 , ;//X3_DESCRIC //"Análise Preliminar"
						STR0149 , ;//X3_DESCSPA //"Análise Preliminar"
						STR0149 , ;//X3_DESCENG //"Análise Preliminar"
						"@!" , "ExistCPO( 'TG6' , M->TGG_ANALIS )" , X3_NAOALTERA_USADO , "" , "TG6" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGG" , "03" , "TGG_CODPLA" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0154 , ;//X3_TITULO //"Plano Emerg."
						STR0154 , ;//X3_TITSPA //"Plano Emerg."
						STR0154 , ;//X3_TITENG //"Plano Emerg."
						STR0155 , ;//X3_DESCRIC //"Plano Emergencial"
						STR0155 , ;//X3_DESCSPA //"Plano Emergencial"
						STR0155 , ;//X3_DESCENG //"Plano Emergencial"
						"@!" , "ExistCPO( 'TBB' , M->TGG_CODPLA ) .AND. MDT855VLRE( 'TGG' )" , X3_EMUSO_USADO , "" , "TBB" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "S" , "S" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGG" , "04" , "TGG_DESCRI" , "C" , 40 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0033 , ;//X3_TITULO //"Descrição"
						STR0033 , ;//X3_TITSPA //"Descrição"
						STR0033 , ;//X3_TITENG //"Descrição"
						STR0151 , ;//X3_DESCRIC //"Descrição do Plano"
						STR0151 , ;//X3_DESCSPA //"Descrição do Plano"
						STR0151 , ;//X3_DESCENG //"Descrição do Plano"
						"@S40" , "" , X3_EMUSO_USADO , "If( INCLUI , '' , NGSEEK( 'TBB' , TGG->TGG_CODPLA , 1 , 'TBB_DESPLA' ) )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "V" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGG" , "05" , "TGG_RESPON" , "C" , 30 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0156 , ;//X3_TITULO //"Responsável"
						STR0156 , ;//X3_TITSPA //"Responsável"
						STR0156 , ;//X3_TITENG //"Responsável"
						STR0157 , ;//X3_DESCRIC //"Nome do Responsável"
						STR0157 , ;//X3_DESCSPA //"Nome do Responsável"
						STR0157 , ;//X3_DESCENG //"Nome do Responsável"
						"@!" , "" , X3_EMUSO_USADO , "MDT855NRE()" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "V" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	
	//Objetivos da Análise TGH
	aAdd( aSX3 , { "TGH" , "01" , "TGH_FILIAL" , "C" , nTamFil , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGH" , "02" , "TGH_ANALIS" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0148 , ;//X3_TITULO //"Análise"
						STR0148 , ;//X3_TITSPA //"Análise"
						STR0148 , ;//X3_TITENG //"Análise"
						STR0149 , ;//X3_DESCRIC //"Análise Preliminar"
						STR0149 , ;//X3_DESCSPA //"Análise Preliminar"
						STR0149 , ;//X3_DESCENG //"Análise Preliminar"
						"@!" , "ExistCPO( 'TG6' , M->TGH_ANALIS )" , X3_NAOALTERA_USADO , "" , "TG6" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGH" , "03" , "TGH_CODOBJ" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0158 , ;//X3_TITULO //"Objetivo"
						STR0158 , ;//X3_TITSPA //"Objetivo"
						STR0158 , ;//X3_TITENG //"Objetivo"
						STR0158 , ;//X3_DESCRIC //"Objetivo"
						STR0158 , ;//X3_DESCSPA //"Objetivo"
						STR0158 , ;//X3_DESCENG //"Objetivo"
						"@!" , "ExistCPO( 'TBH' , M->TGH_CODOBJ ) .AND. MDT855VLRE( 'TGH' )" , X3_EMUSO_USADO , "" , "TBH" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "S" , "S" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGH" , "04" , "TGH_DESCRI" , "C" , 40 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0033 , ;//X3_TITULO //"Descrição"
						STR0033 , ;//X3_TITSPA //"Descrição"
						STR0033 , ;//X3_TITENG //"Descrição"
						STR0159 , ;//X3_DESCRIC //"Descrição do Objetivo"
						STR0159 , ;//X3_DESCSPA //"Descrição do Objetivo"
						STR0159 , ;//X3_DESCENG //"Descrição do Objetivo"
						"@S40" , "" , X3_EMUSO_USADO , "If( INCLUI , '' , NGSEEK( 'TBH' , TGH->TGH_CODOBJ , 1 , 'TBH_DESCRI' ) )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "V" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
						
	//Monitoramentos da Análise TGI
	aAdd( aSX3 , { "TGI" , "01" , "TGI_FILIAL" , "C" , nTamFil , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGI" , "02" , "TGI_ANALIS" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0148 , ;//X3_TITULO //"Análise"
						STR0148 , ;//X3_TITSPA //"Análise"
						STR0148 , ;//X3_TITENG //"Análise"
						STR0149 , ;//X3_DESCRIC //"Análise Preliminar"
						STR0149 , ;//X3_DESCSPA //"Análise Preliminar"
						STR0149 , ;//X3_DESCENG //"Análise Preliminar"
						"@!" , "ExistCPO( 'TG6' , M->TGI_ANALIS )" , X3_NAOALTERA_USADO , "" , "TG6" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGI" , "03" , "TGI_CODMON" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0081 , ;//X3_TITULO //"Monit."
						STR0081 , ;//X3_TITSPA //"Monit."
						STR0081 , ;//X3_TITENG //"Monit."
						STR0081 , ;//X3_DESCRIC //"Monit."
						STR0081 , ;//X3_DESCSPA //"Monit."
						STR0081 , ;//X3_DESCENG //"Monit."
						"@!" , "ExistCPO( 'TCD' , M->TGI_CODMON ) .AND. MDT855VLRE( 'TGI' )" , X3_EMUSO_USADO , "" , "TCD" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "S" , "S" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGI" , "04" , "TGI_DESCRI" , "C" , 40 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0033 , ;//X3_TITULO //"Descrição"
						STR0033 , ;//X3_TITSPA //"Descrição"
						STR0033 , ;//X3_TITENG //"Descrição"
						STR0161 , ;//X3_DESCRIC //"Descrição do Monitoramento"
						STR0161 , ;//X3_DESCSPA //"Descrição do Monitoramento"
						STR0161 , ;//X3_DESCENG //"Descrição do Monitoramento"
						"@S40" , "" , X3_EMUSO_USADO , "If( INCLUI , '' , NGSEEK( 'TCD' , TGI->TGI_CODMON , 1 , 'TCD_DESCRI' ) )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "V" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGI" , "05" , "TGI_PRIORI" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR1228 , ;//X3_TITULO //"Priorização"
						STR1228 , ;//X3_TITSPA //"Priorização"
						STR1228 , ;//X3_TITENG //"Priorização"
						STR1228 , ;//X3_DESCRIC //"Priorização"
						STR1228 , ;//X3_DESCSPA //"Priorização"
						STR1228 , ;//X3_DESCENG //"Priorização"
						"@!" , "Pertence('123456')" , X3_EMUSO_USADO , "'1'" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR1229 , ;//X3_CBOX //"1=Eliminação;2=Substituição;3=Controle de Engenharia;4=Sinalização Alerta;5=Controles Administrativos;6=EPI"
						STR1229 , ;//X3_CBOXSPA
						STR1229 , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
						
	//Históricos
	//Planos de Ação da Análise TGJ
	aAdd( aSX3 , { "TGJ" , "01" , "TGJ_FILIAL" , "C" , nTamFil , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGJ" , "02" , "TGJ_CODHIS" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0090 , ;//X3_TITULO //"Ordem"
						STR0090 , ;//X3_TITSPA //"Ordem"
						STR0090 , ;//X3_TITENG //"Ordem"
						STR0091 , ;//X3_DESCRIC //"N. Ordem"
						STR0091 , ;//X3_DESCSPA //"N. Ordem"
						STR0091 , ;//X3_DESCENG //"N. Ordem"
						"@!" , "" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "V" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGJ" , "03" , "TGJ_ANALIS" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0148 , ;//X3_TITULO //"Análise"
						STR0148 , ;//X3_TITSPA //"Análise"
						STR0148 , ;//X3_TITENG //"Análise"
						STR0149 , ;//X3_DESCRIC //"Análise Preliminar"
						STR0149 , ;//X3_DESCSPA //"Análise Preliminar"
						STR0149 , ;//X3_DESCENG //"Análise Preliminar"
						"@!" , "ExistCPO( 'TG6' , M->TGJ_ANALIS )" , X3_NAOALTERA_USADO , "" , "TG6" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGJ" , "04" , "TGJ_CODPLA" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0150 , ;//X3_TITULO //"Plano Ação"
						STR0150 , ;//X3_TITSPA //"Plano Ação"
						STR0150 , ;//X3_TITENG //"Plano Ação"
						STR0150 , ;//X3_DESCRIC //"Plano Ação"
						STR0150 , ;//X3_DESCSPA //"Plano Ação"
						STR0150 , ;//X3_DESCENG //"Plano Ação"
						"@!" , "ExistCPO( 'TAA' , M->TGJ_CODPLA ) .AND. MDT855VLRE( 'TGJ' )" , X3_EMUSO_USADO , "" , "TAA" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "S" , "S" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGJ" , "05" , "TGJ_DESCRI" , "C" , 40 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0033 , ;//X3_TITULO //"Descrição"
						STR0033 , ;//X3_TITSPA //"Descrição"
						STR0033 , ;//X3_TITENG //"Descrição"
						STR0151 , ;//X3_DESCRIC //"Descrição do Plano"
						STR0151 , ;//X3_DESCSPA //"Descrição do Plano"
						STR0151 , ;//X3_DESCENG //"Descrição do Plano"
						"@!" , "" , X3_EMUSO_USADO , "If( INCLUI , '' , NGSEEK( 'TAA' , TGJ->TGJ_CODPLA , 1 , 'TAA_NOME' ) )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "V" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGJ" , "06" , "TGJ_DTIMPL" , "D" , 8 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0152 , ;//X3_TITULO //"Dt. Implant."
						STR0152 , ;//X3_TITSPA //"Dt. Implant."
						STR0152 , ;//X3_TITENG //"Dt. Implant."
						STR0153 , ;//X3_DESCRIC //"Data da Implantação"
						STR0153 , ;//X3_DESCSPA //"Data da Implantação"
						STR0153 , ;//X3_DESCENG //"Data da Implantação"
						"@!" , "" , X3_EMUSO_USADO , "If( INCLUI , '' , NGSEEK( 'TAA' , TGJ->TGJ_CODPLA , 1 , 'TAA_DTIMPL' ) )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "V" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGJ" , "07" , "TGJ_PRIORI" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR1228 , ;//X3_TITULO //"Priorização"
						STR1228 , ;//X3_TITSPA //"Priorização"
						STR1228 , ;//X3_TITENG  //"Priorização"
						STR1228 , ;//X3_DESCRIC //"Priorização"
						STR1228 , ;//X3_DESCSPA //"Priorização"
						STR1228 , ;//X3_DESCENG //"Priorização"
						"@!" , "Pertence('123456')" , X3_EMUSO_USADO , "'1'" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR1229 , ;//X3_CBOX  //"1=Eliminação;2=Substituição;3=Controle de Engenharia;4=Sinalização Alerta;5=Controles Administrativos;6=EPI"
						STR1229 , ;//X3_CBOXSPA
						STR1229 , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
						
	//Planos Emergenciais TGK
	aAdd( aSX3 , { "TGK" , "01" , "TGK_FILIAL" , "C" , nTamFil , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGK" , "02" , "TGK_CODHIS" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0090 , ;//X3_TITULO //"Ordem"
						STR0090 , ;//X3_TITSPA //"Ordem"
						STR0090 , ;//X3_TITENG //"Ordem"
						STR0091 , ;//X3_DESCRIC //"N. Ordem"
						STR0091 , ;//X3_DESCSPA //"N. Ordem"
						STR0091 , ;//X3_DESCENG //"N. Ordem"
						"@!" , "" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "V" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGK" , "03" , "TGK_ANALIS" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0148 , ;//X3_TITULO //"Análise"
						STR0148 , ;//X3_TITSPA //"Análise"
						STR0148 , ;//X3_TITENG //"Análise"
						STR0149 , ;//X3_DESCRIC //"Análise Preliminar"
						STR0149 , ;//X3_DESCSPA //"Análise Preliminar"
						STR0149 , ;//X3_DESCENG //"Análise Preliminar"
						"@!" , "ExistCPO( 'TG6' , M->TGK_ANALIS )" , X3_NAOALTERA_USADO , "" , "TG6" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGK" , "04" , "TGK_CODPLA" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0154 , ;//X3_TITULO //"Plano Emerg."
						STR0154 , ;//X3_TITSPA //"Plano Emerg."
						STR0154 , ;//X3_TITENG //"Plano Emerg."
						STR0155 , ;//X3_DESCRIC //"Plano Emergencial"
						STR0155 , ;//X3_DESCSPA //"Plano Emergencial"
						STR0155 , ;//X3_DESCENG //"Plano Emergencial"
						"@!" , "ExistCPO( 'TBB' , M->TGK_CODPLA ) .AND. MDT855VLRE( 'TGK' )" , X3_EMUSO_USADO , "" , "TBB" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "S" , "S" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGK" , "05" , "TGK_DESCRI" , "C" , 40 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0033 , ;//X3_TITULO //"Descrição"
						STR0033 , ;//X3_TITSPA //"Descrição"
						STR0033 , ;//X3_TITENG //"Descrição"
						STR0151 , ;//X3_DESCRIC //"Descrição do Plano"
						STR0151 , ;//X3_DESCSPA //"Descrição do Plano"
						STR0151 , ;//X3_DESCENG //"Descrição do Plano"
						"@S40" , "" , X3_EMUSO_USADO , "If( INCLUI , '' , NGSEEK( 'TBB' , TGK->TGK_CODPLA , 1 , 'TBB_DESPLA' ) )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "V" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGK" , "06" , "TGK_RESPON" , "C" , 30 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0156 , ;//X3_TITULO //"Responsável"
						STR0156 , ;//X3_TITSPA //"Responsável"
						STR0156 , ;//X3_TITENG //"Responsável"
						STR0157 , ;//X3_DESCRIC //"Nome do Responsável"
						STR0157 , ;//X3_DESCSPA //"Nome do Responsável"
						STR0157 , ;//X3_DESCENG //"Nome do Responsável"
						"@!" , "" , X3_EMUSO_USADO , "MDT855NRE()" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "V" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	
	//Objetivos da Análise TGL
	aAdd( aSX3 , { "TGL" , "01" , "TGL_FILIAL" , "C" , nTamFil , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGL" , "02" , "TGL_CODHIS" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0090 , ;//X3_TITULO //"Ordem"
						STR0090 , ;//X3_TITSPA //"Ordem"
						STR0090 , ;//X3_TITENG //"Ordem"
						STR0091 , ;//X3_DESCRIC //"N. Ordem"
						STR0091 , ;//X3_DESCSPA //"N. Ordem"
						STR0091 , ;//X3_DESCENG //"N. Ordem"
						"@!" , "" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "V" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGL" , "03" , "TGL_ANALIS" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0148 , ;//X3_TITULO //"Análise"
						STR0148 , ;//X3_TITSPA //"Análise"
						STR0148 , ;//X3_TITENG //"Análise"
						STR0149 , ;//X3_DESCRIC //"Análise Preliminar"
						STR0149 , ;//X3_DESCSPA //"Análise Preliminar"
						STR0149 , ;//X3_DESCENG //"Análise Preliminar"
						"@!" , "ExistCPO( 'TG6' , M->TGL_ANALIS )" , X3_NAOALTERA_USADO , "" , "TG6" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGL" , "04" , "TGL_CODOBJ" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0158 , ;//X3_TITULO //"Objetivo"
						STR0158 , ;//X3_TITSPA //"Objetivo"
						STR0158 , ;//X3_TITENG //"Objetivo"
						STR0158 , ;//X3_DESCRIC //"Objetivo"
						STR0158 , ;//X3_DESCSPA //"Objetivo"
						STR0158 , ;//X3_DESCENG //"Objetivo"
						"@!" , "ExistCPO( 'TBH' , M->TGL_CODOBJ ) .AND. MDT855VLRE( 'TGL' )" , X3_EMUSO_USADO , "" , "TBH" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "S" , "S" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGL" , "05" , "TGL_DESCRI" , "C" , 40 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0033 , ;//X3_TITULO //"Descrição"
						STR0033 , ;//X3_TITSPA //"Descrição"
						STR0033 , ;//X3_TITENG //"Descrição"
						STR0159 , ;//X3_DESCRIC //"Descrição do Objetivo"
						STR0159 , ;//X3_DESCSPA //"Descrição do Objetivo"
						STR0159 , ;//X3_DESCENG //"Descrição do Objetivo"
						"@S40" , "" , X3_EMUSO_USADO , "If( INCLUI , '' , NGSEEK( 'TBH' , TGL->TGL_CODOBJ , 1 , 'TBH_DESCRI' ) )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "V" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
						
	//Monitoramentos da Análise TGM
	aAdd( aSX3 , { "TGM" , "01" , "TGM_FILIAL" , "C" , nTamFil , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGM" , "02" , "TGM_CODHIS" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0090 , ;//X3_TITULO //"Ordem"
						STR0090 , ;//X3_TITSPA //"Ordem"
						STR0090 , ;//X3_TITENG //"Ordem"
						STR0091 , ;//X3_DESCRIC //"N. Ordem"
						STR0091 , ;//X3_DESCSPA //"N. Ordem"
						STR0091 , ;//X3_DESCENG //"N. Ordem"
						"@!" , "" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "V" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGM" , "03" , "TGM_ANALIS" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0148 , ;//X3_TITULO //"Análise"
						STR0148 , ;//X3_TITSPA //"Análise"
						STR0148 , ;//X3_TITENG //"Análise"
						STR0149 , ;//X3_DESCRIC //"Análise Preliminar"
						STR0149 , ;//X3_DESCSPA //"Análise Preliminar"
						STR0149 , ;//X3_DESCENG //"Análise Preliminar"
						"@!" , "ExistCPO( 'TG6' , M->TGM_ANALIS )" , X3_NAOALTERA_USADO , "" , "TG6" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGM" , "04" , "TGM_CODMON" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0160 , ;//X3_TITULO //"Monitoramento"
						STR0160 , ;//X3_TITSPA //"Monitoramento"
						STR0160 , ;//X3_TITENG //"Monitoramento"
						STR0160 , ;//X3_DESCRIC //"Monitoramento"
						STR0160 , ;//X3_DESCSPA //"Monitoramento"
						STR0160 , ;//X3_DESCENG //"Monitoramento"
						"@!" , "ExistCPO( 'TCD' , M->TGM_CODMON ) .AND. MDT855VLRE( 'TGM' )" , X3_EMUSO_USADO , "" , "TCD" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "S" , "S" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGM" , "05" , "TGM_DESCRI" , "C" , 40 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0033 , ;//X3_TITULO //"Descrição"
						STR0033 , ;//X3_TITSPA //"Descrição"
						STR0033 , ;//X3_TITENG //"Descrição"
						STR0161 , ;//X3_DESCRIC //"Descrição do Monitoramento"
						STR0161 , ;//X3_DESCSPA //"Descrição do Monitoramento"
						STR0161 , ;//X3_DESCENG //"Descrição do Monitoramento"
						"@S40" , "" , X3_EMUSO_USADO , "If( INCLUI , '' , NGSEEK( 'TCD' , TGM->TGM_CODMON , 1 , 'TCD_DESCRI' ) )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "V" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL										
	aAdd( aSX3 , { "TGM" , "06" , "TGM_PRIORI" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR1228 , ;//X3_TITULO //"Priorização"
						STR1228 , ;//X3_TITSPA  //"Priorização"
						STR1228 , ;//X3_TITENG  //"Priorização"
						STR1228 , ;//X3_DESCRIC //"Priorização"
						STR1228 , ;//X3_DESCSPA //"Priorização"
						STR1228 , ;//X3_DESCENG //"Priorização"
						"@!" , "Pertence('123456')" , X3_EMUSO_USADO , "'1'" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR1229 , ;//X3_CBOX //"1=Eliminação;2=Substituição;3=Controle de Engenharia;4=Sinalização Alerta;5=Controles Administrativos;6=EPI"
						STR1229 , ;//X3_CBOXSPA
						STR1229 , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	
	
	//TGN - Formulas da Análise
	aAdd( aSX3 , { "TGN" , "01" , "TGN_FILIAL" , "C" , nTamFil , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO##X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGN" , "02" , "TGN_ANALIS" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0148 , ;//X3_TITULO //"Análise"
						STR0148 , ;//X3_TITSPA //"Análise"
						STR0148 , ;//X3_TITENG //"Análise"
						STR0149 , ;//X3_DESCRIC //"Análise Preliminar"
						STR0149 , ;//X3_DESCSPA //"Análise Preliminar"
						STR0149 , ;//X3_DESCENG //"Análise Preliminar"
						"@!" , "ExistCPO( 'TG6' , M->TGN_ANALIS )" , X3_NAOALTERA_USADO , "" , "TG6" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGN" , "03" , "TGN_CODFOR" , "C" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0001 , ;//X3_TITULO //"Fórmula"
						STR0001 , ;//X3_TITSPA //"Fórmula"
						STR0001 , ;//X3_TITENG //"Fórmula"
						STR0027 , ;//X3_DESCRIC //"Código da Fórmula"
						STR0027 , ;//X3_DESCSPA //"Código da Fórmula"
						STR0027 , ;//X3_DESCENG //"Código da Fórmula"
						"@!" , "ExistCPO( 'TG0' , M->TGN_CODFOR )" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGN" , "04" , "TGN_RESULT" , "N" , 9 , 2 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0088 , ;//X3_TITULO //"Resultado"
						STR0088 , ;//X3_TITSPA //"Resultado"
						STR0088 , ;//X3_TITENG //"Resultado"
						STR0088 , ;//X3_DESCRIC //"Resultado"
						STR0088 , ;//X3_DESCSPA //"Resultado"
						STR0088 , ;//X3_DESCENG //"Resultado"
						"@E 999,999.99" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
						
	//TGO - Histórico Formulas da Análise
	aAdd( aSX3 , { "TGO" , "01" , "TGO_FILIAL" , "C" , nTamFil , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO##X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGO" , "02" , "TGO_CODHIS" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0090 , ;//X3_TITULO //"Ordem"
						STR0090 , ;//X3_TITSPA //"Ordem"
						STR0090 , ;//X3_TITENG //"Ordem"
						STR0091 , ;//X3_DESCRIC //"N. Ordem"
						STR0091 , ;//X3_DESCSPA //"N. Ordem"
						STR0091 , ;//X3_DESCENG //"N. Ordem"
						"@!" , "" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "V" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGO" , "03" , "TGO_ANALIS" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0148 , ;//X3_TITULO //"Análise"
						STR0148 , ;//X3_TITSPA //"Análise"
						STR0148 , ;//X3_TITENG //"Análise"
						STR0149 , ;//X3_DESCRIC //"Análise Preliminar"
						STR0149 , ;//X3_DESCSPA //"Análise Preliminar"
						STR0149 , ;//X3_DESCENG //"Análise Preliminar"
						"@!" , "ExistCPO( 'TG6' , M->TGO_ANALIS )" , X3_NAOALTERA_USADO , "" , "TG6" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGO" , "04" , "TGO_CODFOR" , "C" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0001 , ;//X3_TITULO //"Fórmula"
						STR0001 , ;//X3_TITSPA //"Fórmula"
						STR0001 , ;//X3_TITENG //"Fórmula"
						STR0027 , ;//X3_DESCRIC //"Código da Fórmula"
						STR0027 , ;//X3_DESCSPA //"Código da Fórmula"
						STR0027 , ;//X3_DESCENG //"Código da Fórmula"
						"@!" , "ExistCPO( 'TG0' , M->TGO_CODFOR )" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL					
	aAdd( aSX3 , { "TGO" , "04" , "TGO_RESULT" , "N" , 9 , 2 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0088 , ;//X3_TITULO //"Resultado"
						STR0088 , ;//X3_TITSPA //"Resultado"
						STR0088 , ;//X3_TITENG //"Resultado"
						STR0088 , ;//X3_DESCRIC //"Resultado"
						STR0088 , ;//X3_DESCSPA //"Resultado"
						STR0088 , ;//X3_DESCENG //"Resultado"
						"@E 999,999.99" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	
	//Revisões
	aAdd( aSX3 , { "TGP" , "01" , "TGP_FILIAL" , "C" , nTamFil , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGP" , "02" , "TGP_REVISA" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR1257 , ;//X3_TITULO
						STR1257 , ;//X3_TITSPA
						STR1257 , ;//X3_TITENG
						STR1257 , ;//X3_DESCRIC
						STR1257 , ;//X3_DESCSPA
						STR1257 , ;//X3_DESCENG
						"@!" , "EXISTCHAV( 'TGP' , M->TGP_REVISA ) .AND. FREEFORUSE( 'TGP' )" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TGP" , "03" , "TGP_DESCRI" , "C" , 50 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR1113 , ;//X3_TITULO
						STR1113 , ;//X3_TITSPA
						STR1113 , ;//X3_TITENG
						STR1113 , ;//X3_DESCRIC
						STR1113 , ;//X3_DESCSPA
						STR1113 , ;//X3_DESCENG
						"@!" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
						
	// TCY - Danos x Ocorrências
	aAdd( aSX3 , { "TCY" , "01" , "TCY_FILIAL" , "C" , nTamFil , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0025 , ;//X3_TITULO //"Filial"
						STR0025 , ;//X3_TITSPA //"Filial"
						STR0025 , ;//X3_TITENG //"Filial"
						STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
						STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
						STR0026 , ;//X3_DESCENG //"Filial do Sistema"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TCY" , "02" , "TCY_CODOCO" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0171 , ;//X3_TITULO //"Ocorrrência"
						STR0171 , ;//X3_TITSPA //"Ocorrrência"
						STR0171 , ;//X3_TITENG //"Ocorrrência"
						STR0171 , ;//X3_DESCRIC //"Ocorrrência"
						STR0171 , ;//X3_DESCSPA //"Ocorrrência"
						STR0171 , ;//X3_DESCENG //"Ocorrrência"
						"@!" , "" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "V" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TCY" , "03" , "TCY_CODDAN" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0008 , ;//X3_TITULO //"Dano"
						STR0008 , ;//X3_TITSPA //"Dano"
						STR0008 , ;//X3_TITENG //"Dano"
						STR0008 , ;//X3_DESCRIC //"Dano"
						STR0008 , ;//X3_DESCSPA //"Dano"
						STR0008 , ;//X3_DESCENG //"Dano"
						"@!" , "ExistCPO( 'TG8' , M->TCY_CODDAN )" , X3_EMUSO_USADO , "" , "TG8" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "S" , "S" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TCY" , "04" , "TCY_DESCRI" , "C" , 40 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0033 , ;//X3_TITULO //"Descrição"
						STR0033 , ;//X3_TITSPA //"Descrição"
						STR0033 , ;//X3_TITENG //"Descrição"
						STR0033 , ;//X3_DESCRIC //"Descrição"
						STR0033 , ;//X3_DESCSPA //"Descrição"
						STR0033 , ;//X3_DESCENG //"Descrição"
						"@S40" , "" , X3_EMUSO_USADO , "If( INCLUI , '' , NGSEEK( 'TG8' , TCY->TCY_CODDAN , 1 , 'TG8_DESCRI' ) )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "V" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL	
	
	
	//Flag Indicativas
	//TAU - Política
	aAdd( aSX3 , { "TAU" , Nil , "TAU_FLAG" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0162 , ;//X3_TITULO //"Módulo"
						STR0162 , ;//X3_TITSPA //"Módulo"
						STR0162 , ;//X3_TITENG //"Módulo"
						STR0163 , ;//X3_DESCRIC //"Módulo de Criação"
						STR0163 , ;//X3_DESCSPA //"Módulo de Criação"
						STR0163 , ;//X3_DESCENG //"Módulo de Criação"
						"@!" , "MdtValTip( M->TAU_FLAG , 'TAU' )" , X3_NAOALTERA_USADO , "If(nModulo==35,'2',If(nModulo==56,'1','3'))" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0164 , ;//X3_CBOX //"1=SGA;2=MDT;3=Ambos"
						STR0164 , ;//X3_CBOXSPA //"1=SGA;2=MDT;3=Ambos"
						STR0164 , ;//X3_CBOXENG //"1=SGA;2=MDT;3=Ambos"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
    aAdd( aSX3 , { "TAU" , Nil , "TAU_TIPO" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0187 , ;//X3_TITULO //"Tipo"
						STR0187 , ;//X3_TITSPA //"Tipo"
						STR0187 , ;//X3_TITENG //"Tipo"
						STR1241 , ;//X3_DESCRIC //"Tipo Polótica"
						STR1241 , ;//X3_DESCSPA //"Tipo Polótica"
						STR1241 , ;//X3_DESCENG //"Tipo Polótica"
						"@!" , "Pertence('1234')" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR1231 , ;//X3_CBOX //"1=Ambiental;2=QSMS;3=SMS;4=SSO"
						STR1231 , ;//X3_CBOXSPA //"1=Ambiental;2=QSMS;3=SMS;4=SSO"
						STR1231 , ;//X3_CBOXENG //"1=Ambiental;2=QSMS;3=SMS;4=SSO"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
    
	//TBH - Objetivos
	aAdd( aSX3 , { "TBH" , Nil , "TBH_FLAG" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0162 , ;//X3_TITULO //"Módulo"
						STR0162 , ;//X3_TITSPA //"Módulo"
						STR0162 , ;//X3_TITENG //"Módulo"
						STR0163 , ;//X3_DESCRIC //"Módulo de Criação"
						STR0163 , ;//X3_DESCSPA //"Módulo de Criação"
						STR0163 , ;//X3_DESCENG //"Módulo de Criação"
						"@!" , "MdtValTip( M->TBH_FLAG , 'TBH' )" , X3_NAOALTERA_USADO , "If(nModulo==35,'2',If(nModulo==56,'1','3'))" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0164 , ;//X3_CBOX //"1=SGA;2=MDT;3=Ambos"
						STR0164 , ;//X3_CBOXSPA //"1=SGA;2=MDT;3=Ambos"
						STR0164 , ;//X3_CBOXENG //"1=SGA;2=MDT;3=Ambos"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TBH" , Nil , "TBH_TIPO" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0187 , ;//X3_TITULO //"Tipo"
						STR0187 , ;//X3_TITSPA //"Tipo"
						STR0187 , ;//X3_TITENG //"Tipo"
						STR1242 , ;//X3_DESCRIC //"Tipo Objetivo"
						STR1242 , ;//X3_DESCSPA //"Tipo Objetivo"
						STR1242 , ;//X3_DESCENG //"Tipo Objetivo"
						"@!" , "Pertence('1234')" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR1231 , ;//X3_CBOX //"1=Ambiental;2=QSMS;3=SMS;4=SSO"
						STR1231 , ;//X3_CBOXSPA //"1=Ambiental;2=QSMS;3=SMS;4=SSO"
						STR1231 , ;//X3_CBOXENG //"1=Ambiental;2=QSMS;3=SMS;4=SSO"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
						
	//TCD - Monitoramento
	aAdd( aSX3 , { "TCD" , Nil , "TCD_FLAG" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0162 , ;//X3_TITULO //"Módulo"
						STR0162 , ;//X3_TITSPA //"Módulo"
						STR0162 , ;//X3_TITENG //"Módulo"
						STR0163 , ;//X3_DESCRIC //"Módulo de Criação"
						STR0163 , ;//X3_DESCSPA //"Módulo de Criação"
						STR0163 , ;//X3_DESCENG //"Módulo de Criação"
						"@!" , "MdtValTip( M->TCD_FLAG , 'TCD' )" , X3_NAOALTERA_USADO , "If(nModulo==35,'2',If(nModulo==56,'1','3'))" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0164 , ;//X3_CBOX //"1=SGA;2=MDT;3=Ambos"
						STR0164 , ;//X3_CBOXSPA //"1=SGA;2=MDT;3=Ambos"
						STR0164 , ;//X3_CBOXENG //"1=SGA;2=MDT;3=Ambos"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TCD" , Nil , "TCD_TIPO" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0187 , ;//X3_TITULO //"Tipo"
						STR0187 , ;//X3_TITSPA //"Tipo"
						STR0187 , ;//X3_TITENG //"Tipo"
						STR1243 , ;//X3_DESCRIC //"Tipo Monitoramento"
						STR1243 , ;//X3_DESCSPA //"Tipo Monitoramento"
						STR1243 , ;//X3_DESCENG //"Tipo Monitoramento"
						"@!" , "Pertence('1234')" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR1231 , ;//X3_CBOX //"1=Ambiental;2=QSMS;3=SMS;4=SSO"
						STR1231 , ;//X3_CBOXSPA //"1=Ambiental;2=QSMS;3=SMS;4=SSO"
						STR1231 , ;//X3_CBOXENG //"1=Ambiental;2=QSMS;3=SMS;4=SSO"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TCD" , Nil , "TCD_CODPER" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0031 , ;//X3_TITULO //"Perigo"
						STR0031 , ;//X3_TITSPA //"Perigo"
						STR0031 , ;//X3_TITENG //"Perigo"
						STR0032 , ;//X3_DESCRIC //"Código do Perigo"
						STR0032 , ;//X3_DESCSPA //"Código do Perigo"
						STR0032 , ;//X3_DESCENG //"Código do Perigo"
						"@!" , "ExistCpo( 'TG1' , M->TCD_CODPER )" , X3_EMUSO_USADO , "" , "TG1" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "S" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "M->TCD_FLAG $ '23'" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "S" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TCD" , Nil , "TCD_NOMPER" , "C" , 40 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0092 , ;//X3_TITULO //"Nome Perigo"
						STR0092 , ;//X3_TITSPA //"Nome Perigo"
						STR0092 , ;//X3_TITENG //"Nome Perigo"
						STR0093 , ;//X3_DESCRIC //"Nome do Perigo"
						STR0093 , ;//X3_DESCSPA //"Nome do Perigo"
						STR0093 , ;//X3_DESCENG //"Nome do Perigo"
						"@S30" , "" , X3_EMUSO_USADO , "TG1->( vDisp( TCD->TCD_CODPER , 'TG1_DESCRI' ) )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "V" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"IF( TG1->( dbSeek( xFilial( 'TG1' ) + TCD->TCD_CODPER ) ) , TG1->TG1_DESCRI ,'')" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TCD" , Nil , "TCD_CODDAN" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0008 , ;//X3_TITULO //"Dano"
						STR0008 , ;//X3_TITSPA //"Dano"
						STR0008 , ;//X3_TITENG //"Dano"
						STR0165 , ;//X3_DESCRIC //"C´digo do Dano"
						STR0165 , ;//X3_DESCSPA //"C´digo do Dano"
						STR0165 , ;//X3_DESCENG //"C´digo do Dano"
						"@!" , "ExistCpo( 'TG8' , M->TCD_CODDAN )" , X3_EMUSO_USADO , "" , "TG8" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "S" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						" " , ;//X3_CBOX
						" " , ;//X3_CBOXSPA
						" " , ;//X3_CBOXENG
						"" , "M->TCD_FLAG $ '23'" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TCD" , Nil , "TCD_DESDAN" , "C" , 40 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0095 , ;//X3_TITULO //"Nome Dano"
						STR0095 , ;//X3_TITSPA //"Nome Dano"
						STR0095 , ;//X3_TITENG //"Nome Dano"
						STR0096 , ;//X3_DESCRIC //"Nome do Dano"
						STR0096 , ;//X3_DESCSPA //"Nome do Dano"
						STR0096 , ;//X3_DESCENG //"Nome do Dano"
						"@S30" , "" , X3_EMUSO_USADO , "TG8->( vDisp( TCD->TCD_CODDAN , 'TG8_DESCRI' ) )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "V" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"IF( TG8->( dbSeek( xFilial( 'TG8' ) + TCD->TCD_CODDAN ) ) , TG8->TG8_DESCRI ,'')" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
		
	//TCO - Oportunidade de Melhoria
	aAdd( aSX3 , { "TCO" , Nil , "TCO_FLAG" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0162 , ;//X3_TITULO //"Módulo"
						STR0162 , ;//X3_TITSPA //"Módulo"
						STR0162 , ;//X3_TITENG //"Módulo"
						STR0163 , ;//X3_DESCRIC //"Módulo de Criação"
						STR0163 , ;//X3_DESCSPA //"Módulo de Criação"
						STR0163 , ;//X3_DESCENG //"Módulo de Criação"
						"@!" , "MdtValTip( M->TCO_FLAG , 'TCO' )" , X3_NAOALTERA_USADO , "If(nModulo==35,'2',If(nModulo==56,'1','3'))" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0164 , ;//X3_CBOX //"1=SGA;2=MDT;3=Ambos"
						STR0164 , ;//X3_CBOXSPA //"1=SGA;2=MDT;3=Ambos"
						STR0164 , ;//X3_CBOXENG //"1=SGA;2=MDT;3=Ambos"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TCO" , Nil , "TCO_TIPO" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0187 , ;//X3_TITULO //"Tipo"
						STR0187 , ;//X3_TITSPA //"Tipo"
						STR0187 , ;//X3_TITENG //"Tipo"
						STR1230 , ;//X3_DESCRIC //"Tipo Oport."
						STR1230 , ;//X3_DESCSPA //"Tipo Oport."
						STR1230 , ;//X3_DESCENG //"Tipo Oport."
						"@!" , "Pertence('1234')" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR1231 , ;//X3_CBOX //"1=Ambiental;2=QSMS;3=SMS;4=SSO"
						STR1231 , ;//X3_CBOXSPA //"1=Ambiental;2=QSMS;3=SMS;4=SSO"
						STR1231 , ;//X3_CBOXENG //"1=Ambiental;2=QSMS;3=SMS;4=SSO"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TCO" , Nil , "TCO_CODDAN" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0008 , ;//X3_TITULO //"Dano"
						STR0008 , ;//X3_TITSPA //"Dano"
						STR0008 , ;//X3_TITENG //"Dano"
						STR0165 , ;//X3_DESCRIC //"C´digo do Dano"
						STR0165 , ;//X3_DESCSPA //"C´digo do Dano"
						STR0165 , ;//X3_DESCENG //"C´digo do Dano"
						"@!" , "ExistCpo('TG8' , M->TCO_CODDAN)" , X3_EMUSO_USADO , "" , "TG8" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "S" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						" " , ;//X3_CBOX
						" " , ;//X3_CBOXSPA
						" " , ;//X3_CBOXENG
						"" , "M->TCO_FLAG $ '23'" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TCO" , Nil , "TCO_DESDAN" , "C" , 20 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0095 , ;//X3_TITULO //"Nome Dano"
						STR0095 , ;//X3_TITSPA //"Nome Dano"
						STR0095 , ;//X3_TITENG //"Nome Dano"
						STR0096 , ;//X3_DESCRIC //"Nome do Dano"
						STR0096 , ;//X3_DESCSPA //"Nome do Dano"
						STR0096 , ;//X3_DESCENG //"Nome do Dano"
						"@S30" , "" , X3_EMUSO_USADO , "TG8->( vDisp( TCO->TCO_CODDAN , 'TG8_DESCRI' ) )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "V" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"IF( TG8->( dbSeek( xFilial( 'TG8' ) + TCO->TCO_CODDAN ) ) , TG8->TG8_DESCRI ,'')" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TCO" , Nil , "TCO_CODFUN" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0166 , ;//X3_TITULO //"Func. Autor"
						STR0166 , ;//X3_TITSPA //"Func. Autor"
						STR0166 , ;//X3_TITENG //"Func. Autor"
						STR0167 , ;//X3_DESCRIC //"Funcionário Autor"
						STR0167 , ;//X3_DESCSPA //"Funcionário Autor"
						STR0167 , ;//X3_DESCENG //"Funcionário Autor"
						"@!" , "ExistCpo( 'SRA' , M->TCO_CODFUN )" , X3_EMUSO_USADO , "" , "SRA" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "S" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						" " , ;//X3_CBOX
						" " , ;//X3_CBOXSPA
						" " , ;//X3_CBOXENG
						"" , "M->TCO_FLAG $ '23'" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TCO" , Nil , "TCO_NOMFUN" , "C" , 20 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0168 , ;//X3_TITULO //"Nome Func."
						STR0168 , ;//X3_TITSPA //"Nome Func."
						STR0168 , ;//X3_TITENG //"Nome Func."
						STR0169 , ;//X3_DESCRIC //"Nome do Funcionário"
						STR0169 , ;//X3_DESCSPA //"Nome do Funcionário"
						STR0169 , ;//X3_DESCENG //"Nome do Funcionário"
						"@S30" , "" , X3_EMUSO_USADO , "SRA->( vDisp( TCO->TCO_CODFUN , 'RA_NOME' ) )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "V" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"IF( SRA->( dbSeek( xFilial( 'SRA' ) + TCO->TCO_CODFUN ) ) , SRA->RA_NOME ,'')" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	
	//TNC - Acidentes
	aAdd( aSX3 , { "TNC" , Nil , "TNC_ANALIS" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0148 , ;//X3_TITULO //"Análise"
						STR0148 , ;//X3_TITSPA //"Análise"
						STR0148 , ;//X3_TITENG //"Análise"
						STR0170 , ;//X3_DESCRIC //"Cod. Analise Prelim."
						STR0170 , ;//X3_DESCSPA //"Cod. Analise Prelim."
						STR0170 , ;//X3_DESCENG //"Cod. Analise Prelim."
						"@!" , "ExistCpo( 'TG6' , M->TNC_ANALIS , 1 )" , X3_EMUSO_USADO , "" , "TG6" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						" " , ;//X3_CBOX
						" " , ;//X3_CBOXSPA
						" " , ;//X3_CBOXENG
						"" , "Empty( M->TNC_NUMRIS )" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TNC" , Nil , "TNC_OCOPLA" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0171 , ;//X3_TITULO //"Ocorrrência"
						STR0171 , ;//X3_TITSPA //"Ocorrrência"
						STR0171 , ;//X3_TITENG //"Ocorrrência"
						STR0172 , ;//X3_DESCRIC //"Ocor. Plan. Emerg."
						STR0172 , ;//X3_DESCSPA //"Ocor. Plan. Emerg."
						STR0172 , ;//X3_DESCENG //"Ocor. Plan. Emerg."
						"@!" , "If(!Empty(M->TNC_OCOPLA),ExistCpo( 'TBV' , M->TNC_OCOPLA , 1 ),.T.)" , X3_EMUSO_USADO , "" , "TBV" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						" " , ;//X3_CBOX
						" " , ;//X3_CBOXSPA
						" " , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL					
	
	//TBB - Plano Emergencial
	aAdd( aSX3 , { "TBB" , Nil , "TBB_INDAVA" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0056 , ;//X3_TITULO //"Avaliação"
						STR0056 , ;//X3_TITSPA //"Avaliação"
						STR0056 , ;//X3_TITENG //"Avaliação"
						STR0173 , ;//X3_DESCRIC //"Indica Avaliação"
						STR0173 , ;//X3_DESCSPA //"Indica Avaliação"
						STR0173 , ;//X3_DESCENG //"Indica Avaliação"
						"@!" , "Pertence('123') .AND. SG180VLIND()" , X3_EMUSO_USADO , "'1'" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0174 , ;//X3_CBOX //"1=Primeira;2=Necessita Reavaliação;3=Reavaliado"
						STR0174 , ;//X3_CBOXSPA //"1=Primeira;2=Necessita Reavaliação;3=Reavaliado"
						STR0174 , ;//X3_CBOXENG //"1=Primeira;2=Necessita Reavaliação;3=Reavaliado"
						"" , "!INCLUI" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL	
	
	//TCG - Responsáveis pelo monitoramento
	aAdd( aSX3 , { "TCG" , Nil , "TCG_TIPRES" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0175 , ;//X3_TITULO //"Tip. Resp."
						STR0175 , ;//X3_TITSPA //"Tip. Resp."
						STR0175 , ;//X3_TITENG //"Tip. Resp."
						STR0176 , ;//X3_DESCRIC //"Tipo Responsável"
						STR0176 , ;//X3_DESCSPA //"Tipo Responsável"
						STR0176 , ;//X3_DESCENG //"Tipo Responsável"
						"@!" , "Pertence('12') .AND. SG390VLTIP()" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0177 , ;//X3_CBOX //"1=Usuário;2=Funcionário"
						STR0177 , ;//X3_CBOXSPA //"1=Usuário;2=Funcionário"
						STR0177 , ;//X3_CBOXENG //"1=Usuário;2=Funcionário"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	
	//TCH - Medicoes Executadas
	aAdd( aSX3 , { "TCH" , Nil , "TCH_CODPLA" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0178 , ;//X3_TITULO //"Plano"
						STR0178 , ;//X3_TITSPA //"Plano"
						STR0178 , ;//X3_TITENG //"Plano"
						STR0179 , ;//X3_DESCRIC //"Código do Plano de Ação"
						STR0179 , ;//X3_DESCSPA //"Código do Plano de Ação"
						STR0179 , ;//X3_DESCENG //"Código do Plano de Ação"
						"@!" , "If( !Empty( M->TCH_CODPLA ) , ExistCpo( 'TAA' , M->TCH_CODPLA ) , .T. )" , X3_EMUSO_USADO , "" , "TAA" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "S" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TCH" , Nil , "TCH_DESPLA" , "C" , 40 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0033 , ;//X3_TITULO //"Descrição"
						STR0033 , ;//X3_TITSPA //"Descrição"
						STR0033 , ;//X3_TITENG //"Descrição"
						STR0151 , ;//X3_DESCRIC //"Descrição do Plano"
						STR0151 , ;//X3_DESCSPA //"Descrição do Plano"
						STR0151 , ;//X3_DESCENG //"Descrição do Plano"
						"@!" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "V" , "V" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	//TBG - CheckList
	aAdd( aSX3 , { "TBG" , Nil , "TBG_TIPQUE" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0187 , ;//X3_TITULO //"Tip. Chk."
						STR0187 , ;//X3_TITSPA //"Tip. Chk."
						STR0187 , ;//X3_TITENG //"Tip. Chk."
						STR0181 , ;//X3_DESCRIC //"Tipo CheckList"
						STR0181 , ;//X3_DESCSPA //"Tipo CheckList"
						STR0181 , ;//X3_DESCENG //"Tipo CheckList"
						"@!" , "Pertence('12') .AND. SG220VLTIP()" , X3_EMUSO_USADO , "'1'" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0182 , ;//X3_CBOX //"1=CheckList;2=Questionário"
						STR0182 , ;//X3_CBOXSPA //"1=CheckList;2=Questionário"
						STR0182 , ;//X3_CBOXENG //"1=CheckList;2=Questionário"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TBQ" , Nil , "TBQ_TIPQUE" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0187 , ;//X3_TITULO //"Tip. Chk."
						STR0187 , ;//X3_TITSPA //"Tip. Chk."
						STR0187 , ;//X3_TITENG //"Tip. Chk."
						STR0181 , ;//X3_DESCRIC //"Tipo CheckList"
						STR0181 , ;//X3_DESCSPA //"Tipo CheckList"
						STR0181 , ;//X3_DESCENG //"Tipo CheckList"
						"@!" , "Pertence('12')" , X3_EMUSO_USADO , "'1'" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0182 , ;//X3_CBOX //"1=CheckList;2=Questionário"
						STR0182 , ;//X3_CBOXSPA //"1=CheckList;2=Questionário"
						STR0182 , ;//X3_CBOXENG //"1=CheckList;2=Questionário"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	
	//TNI - Plano de Ação 
	aAdd( aSX3 , { "TNI" , Nil , "TNI_DETALH" , "M" , 10 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0353 , ;//X3_TITULO //"Detalhamento"
						STR0353 , ;//X3_TITSPA //"Detalhamento"
						STR0353 , ;//X3_TITENG //"Detalhamento"
						STR0353 , ;//X3_DESCRIC //"Detalhamento"
						STR0353 , ;//X3_DESCSPA //"Detalhamento"
						STR0353 , ;//X3_DESCENG //"Detalhamento"
						"@!" , "" , X3_EMUSO_USADO , "IF(INCLUI,'',MSMM(TNI->TNI_MMSYP1,80))" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX 
						"" , ;//X3_CBOXSPA 
						"" , ;//X3_CBOXENG 
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	aAdd( aSX3 , { "TNI" , Nil , "TNI_MMSYP1" , "C" , 06 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0353 , ;//X3_TITULO //"Detalhamento"
						STR0353 , ;//X3_TITSPA //"Detalhamento"
						STR0353 , ;//X3_TITENG //"Detalhamento"
						STR0353 , ;//X3_DESCRIC //"Detalhamento"
						STR0353 , ;//X3_DESCSPA //"Detalhamento"
						STR0353 , ;//X3_DESCENG //"Detalhamento"
						"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX 
						"" , ;//X3_CBOXSPA 
						"" , ;//X3_CBOXENG 
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	//---------------------
	// Utilizacao de SX3
	//---------------------
	//TCD - Monitoramento
	aAdd( aSx3Alter, { "TCD" , "TCD_ASPECT" , "X3_WHEN"    , "M->TCD_FLAG $ '13'" } )
	aAdd( aSx3Alter, { "TCD" , "TCD_IMPACT" , "X3_WHEN"    , "M->TCD_FLAG $ '13'" } )
	
	//TCO - Oportunidade de Melhoria
	aAdd( aSx3Alter, { "TCO" , "TCO_CODIMP" , "X3_RESERV"  , X3_USADO_RESERV      } )
	aAdd( aSx3Alter, { "TCO" , "TCO_CODIMP" , "X3_OBRIGAT" , ""                   } )
	aAdd( aSx3Alter, { "TCO" , "TCO_CODIMP" , "X3_WHEN"    , "M->TCO_FLAG $ '13'" } )
	aAdd( aSx3Alter, { "TCO" , "TCO_DESIMP" , "X3_RESERV"  , X3_USADO_RESERV      } )
	aAdd( aSx3Alter, { "TCO" , "TCO_DESIMP" , "X3_OBRIGAT" , ""                   } )
	aAdd( aSx3Alter, { "TCO" , "TCO_CODRES" , "X3_RESERV"  , X3_USADO_RESERV      } )
	aAdd( aSx3Alter, { "TCO" , "TCO_CODRES" , "X3_OBRIGAT" , ""                   } )
	aAdd( aSx3Alter, { "TCO" , "TCO_CODRES" , "X3_WHEN"    , "M->TCO_FLAG $ '13'" } )
	aAdd( aSx3Alter, { "TCO" , "TCO_DESRES" , "X3_RESERV"  , X3_USADO_RESERV      } )
	aAdd( aSx3Alter, { "TCO" , "TCO_DESRES" , "X3_OBRIGAT" , ""                   } )
	                            	
	//TCG - Responsáveis do Monitoramento
	aAdd( aSx3Alter, { "TCG" , "TCG_CODRES" , "X3_VALID"   , "SG390VLFUN()"       } )
	aAdd( aSx3Alter, { "TCG" , "TCG_NOMRES" , "X3_RELACAO" , "SG390DEFUN()"       } )
	
	//TBG - Responsáveis do Monitoramento
	aAdd( aSx3Alter, { "TBG" , "TBG_CODCHK" , "X3_VALID"   , "SG220VLFUN()"       } )
	aAdd( aSx3Alter, { "TBG" , "TBG_CODCHK" , "X3_VLDUSER" , ""       } )
	aAdd( aSx3Alter, { "TBG" , "TBG_CODCHK" , "X3_TRIGGER" , "N"       } )
	aAdd( aSx3Alter, { "TBG" , "TBG_DESCHK" , "X3_RELACAO" , "SG220DEFUN()"       } )
	
	//TCH - Monitoramentos Executados
	aAdd( aSx3Alter, { "TCH" , "TCH_DTCOLE" , "X3_VISUAL" , "A"      } )
	aAdd( aSx3Alter, { "TCH" , "TCH_HRCOLE" , "X3_VISUAL" , "A"      } )
	aAdd( aSx3Alter, { "TCH" , "TCH_CODCRI" , "X3_VISUAL" , "A"      } )
	aAdd( aSx3Alter, { "TCH" , "TCH_CODCRI" , "X3_F3"     , "TCCMON" } )
	
	//-----------------
	// Criacao de SIX
	//-----------------	
	//Perigos
	aAdd( aSIX , { "TG1" , "1" , ;//INDICE//ORDEM
						"TG1_FILIAL+TG1_CODPER" , ;//CHAVE
						STR0031 , ;//DESCRICAO //"Perigo"
						STR0031 , ;//DESCSPA //"Perigo"
						STR0031 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Perigo"
	aAdd( aSIX , { "TG1" , "2" , ;//INDICE//ORDEM
						"TG1_FILIAL+TG1_DESCRI" , ;//CHAVE
						STR0183 , ;//DESCRICAO //"Desc Perigo"
						STR0183 , ;//DESCSPA //"Desc Perigo"
						STR0183 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Desc Perigo"
	
	//Criterios de Avaliacao do Perigo										
	aAdd( aSIX , { "TG2" , "1" , ;//INDICE//ORDEM
						"TG2_FILIAL+TG2_CODAVA" , ;//CHAVE
						STR0056 , ;//DESCRICAO //"Avaliação"
						STR0056 , ;//DESCSPA //"Avaliação"
						STR0056 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Avaliação"
	aAdd( aSIX , { "TG2" , "2" , ;//INDICE//ORDEM
						"TG2_FILIAL+TG2_DESCRI" , ;//CHAVE
						STR0048 , ;//DESCRICAO //"Descricao"
						STR0048 , ;//DESCSPA //"Descricao"
						STR0048 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Descricao"
	
	//Opções de Avaliação do Perigo
	aAdd( aSIX , { "TG3" , "1" , ;//INDICE//ORDEM
						"TG3_FILIAL+TG3_CODAVA+TG3_CODOPC" , ;//CHAVE
						STR0056+" + "+STR0058 , ;//DESCRICAO //"Avaliação"###"Cod. Opção"
						STR0056+" + "+STR0058 , ;//DESCSPA //"Avaliação"###"Cod. Opção"
						STR0056+" + "+STR0058 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Avaliação"###"Cod. Opção"
	
	//Classes					
	aAdd( aSIX , { "TG4" , "1" , ;//INDICE//ORDEM
						"TG4_FILIAL+TG4_CODCLA" , ;//CHAVE
						STR0063 , ;//DESCRICAO //"Classe"
						STR0063 , ; //"Classe"
						STR0063 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Classe"
	aAdd( aSIX , { "TG4" , "2" , ;//INDICE//ORDEM
						"TG4_FILIAL+TG4_DESCRI" , ;//CHAVE
						STR0065 , ;//DESCRICAO //"Desc. Classe"
						STR0065 , ;//DESCSPA //"Desc. Classe"
						STR0065 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Desc. Classe"
	
	//Perigo x Avaliação					
	aAdd( aSIX , { "TG5" , "1" , ;//INDICE//ORDEM
						"TG5_FILIAL+TG5_CODPER+TG5_CODAVA+TG5_CODOPC+DTOS(TG5_DTRESU)" , ;//CHAVE
						STR0031 + " + " + STR0056 + " + " + STR0084 + " + " + STR0086 , ;//DESCRICAO //"Perigo"###"Avaliação"###"Opção"###"Data Result."
						STR0031 + " + " + STR0056 + " + " + STR0084 + " + " + STR0086 , ;//DESCSPA //"Perigo"###"Avaliação"###"Opção"###"Data Result."
						STR0031 + " + " + STR0056 + " + " + STR0084 + " + " + STR0086 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Perigo"###"Avaliação"###"Opção"###"Data Result."
	aAdd( aSIX , { "TG5" , "2" , ;//INDICE//ORDEM
						"TG5_FILIAL+TG5_CODAVA+TG5_CODOPC" , ;//CHAVE
						STR0056 + " + " + STR0084 , ;//DESCRICAO //"Avaliação"###"Opção"
						STR0056 + " + " + STR0084 , ;//DESCSPA //"Avaliação"###"Opção"
						STR0056 + " + " + STR0084 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Avaliação"###"Opção"
	
	//Analise de Risco
	aAdd( aSIX , { "TG6" , "1" , ;//INDICE//ORDEM
						"TG6_FILIAL+TG6_ORDEM+TG6_CODPER" , ;//CHAVE
						STR0090 + " + " + STR0031 , ;//DESCRICAO //"Ordem"###"Perigo"
						STR0090 + " + " + STR0031 , ;//DESCSPA //"Ordem"###"Perigo"
						STR0090 + " + " + STR0031 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Ordem"###"Perigo"
	aAdd( aSIX , { "TG6" , "2" , ;//INDICE//ORDEM
						"TG6_FILIAL+TG6_CODCLA" , ;//CHAVE
						STR0063 , ;//DESCRICAO //"Classe"
						STR0063 , ;//DESCSPA //"Classe"
						STR0063 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Classe"
	aAdd( aSIX , { "TG6" , "3" , ;//INDICE//ORDEM
						"TG6_FILIAL+TG6_CODPER+TG6_CODDAN" , ;//CHAVE
						STR0031 + " + " + STR0008 , ;//DESCRICAO //"Perigo"###"Dano"
						STR0031 + " + " + STR0008 , ;//DESCSPA //"Perigo"###"Dano"
						STR0031 + " + " + STR0008 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Perigo"###"Dano"
	aAdd( aSIX , { "TG6" , "4" , ;//INDICE//ORDEM
						"TG6_FILIAL+TG6_CODDAN" , ;//CHAVE
						STR0008 , ;//DESCRICAO //"Dano"
						STR0008 , ;//DESCSPA //"Dano"
						STR0008 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Dano"
	aAdd( aSIX , { "TG6" , "5" , ;//INDICE//ORDEM
						"TG6_FILIAL+TG6_CODEST+TG6_CODNIV+TG6_CODPER+TG6_CODDAN" , ;//CHAVE
						STR0099 + " + " + STR0101 + " + " + STR0031 + " + " + STR0008 , ;//DESCRICAO //"Estrutura"###"Nível"###"Perigo"###"Dano"
						STR0099 + " + " + STR0101 + " + " + STR0031 + " + " + STR0008 , ;//DESCSPA //"Estrutura"###"Nível"###"Perigo"###"Dano"
						STR0099 + " + " + STR0101 + " + " + STR0031 + " + " + STR0008 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Estrutura"###"Nível"###"Perigo"###"Dano"
	aAdd( aSIX , { "TG6" , "6" , ;//INDICE//ORDEM
						"TG6_FILIAL+TG6_NUMRIS" , ;//CHAVE
						STR0099 + " + " + STR0184 , ;//DESCRICAO //"Estrutura"###"Risco"
						STR0099 + " + " + STR0184 , ;//DESCSPA //"Estrutura"###"Risco"
						STR0099 + " + " + STR0184 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Estrutura"###"Risco"
	
	//Perigo x Avaliação					
	aAdd( aSIX , { "TG7" , "1" , ;//INDICE//ORDEM
						"TG7_FILIAL+TG7_ORDEM+TG7_CODAVA+TG7_CODOPC" , ;//CHAVE
						STR0091 + " + " + STR0056 + " + " + STR0084 , ;//DESCRICAO //"N. Ordem"###"Avaliação"###"Opção"
						STR0091 + " + " + STR0056 + " + " + STR0084 , ;//DESCSPA //"N. Ordem"###"Avaliação"###"Opção"
						STR0091 + " + " + STR0056 + " + " + STR0084 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"N. Ordem"###"Avaliação"###"Opção"
	aAdd( aSIX , { "TG7" , "2" , ;//INDICE//ORDEM
						"TG7_FILIAL+TG7_CODAVA+TG7_CODOPC" , ;//CHAVE
						STR0056 + " + " + STR0084 , ;//DESCRICAO //"Avaliação"###"Opção"
						STR0056 + " + " + STR0084 , ;//DESCSPA //"Avaliação"###"Opção"
						STR0056 + " + " + STR0084 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Avaliação"###"Opção"
	
	//Dano
	aAdd( aSIX , { "TG8" , "1" , ;//INDICE//ORDEM
						"TG8_FILIAL+TG8_CODDAN" , ;//CHAVE
						STR0008 , ;//DESCRICAO //"Dano"
						STR0008 , ;//DESCSPA //"Dano"
						STR0008 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Dano"
	aAdd( aSIX , { "TG8" , "2" , ;//INDICE//ORDEM
						"TG8_FILIAL+TG8_DESCRI" , ;//CHAVE
						STR0185 , ;//DESCRICAO //"Desc Dano"
						STR0185 , ;//DESCSPA //"Desc Dano"
						STR0185 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Desc Dano"
	
	//Perigo x Area															
	aAdd( aSIX , { "TG9" , "1" , ;//INDICE//ORDEM
						"TG9_FILIAL+TG9_CODPER+TG9_CODEST+TG9_CODNIV" , ;//CHAVE
						STR0031 + " + " + STR0099 + " + " + STR0101 , ;//DESCRICAO //"Perigo"###"Estrutura"###"Nível"
						STR0031 + " + " + STR0099 + " + " + STR0101 , ;//DESCSPA //"Perigo"###"Estrutura"###"Nível"
						STR0031 + " + " + STR0099 + " + " + STR0101 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Perigo"###"Estrutura"###"Nível"
	aAdd( aSIX , { "TG9" , "2" , ;//INDICE//ORDEM
						"TG9_FILIAL+TG9_CODEST+TG9_CODNIV" , ;//CHAVE
						STR0099 + " + " + STR0101 , ;//DESCRICAO //"Estrutura"###"Nível"
						STR0099 + " + " + STR0101 , ;//DESCSPA //"Estrutura"###"Nível"
						STR0099 + " + " + STR0101 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Estrutura"###"Nível"
	
	//Dano x Requisito					
	aAdd( aSIX , { "TGA" , "1" , ;//INDICE//ORDEM
						"TGA_FILIAL+TGA_CODDAN+TGA_CODLEG" , ;//CHAVE
						STR0008 + " + " + STR0186 , ;//DESCRICAO //"Dano"###"Legislação"
						STR0008 + " + " + STR0186 , ;//DESCSPA //"Dano"###"Legislação"
						STR0008 + " + " + STR0186 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME					 //"Dano"###"Legislação"
	aAdd( aSIX , { "TGA" , "2" , ;//INDICE//ORDEM
						"TGA_FILIAL+TGA_CODLEG" , ;//CHAVE
						STR0186 , ;//DESCRICAO //"Legislação"
						STR0186 , ;//DESCSPA //"Legislação"
						STR0186 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Legislação"
	
	//Perigo x Requisito					
	aAdd( aSIX , { "TGB" , "1" , ;//INDICE//ORDEM
						"TGB_FILIAL+TGB_CODPER+TGB_CODLEG" , ;//CHAVE
						STR0031 + " + " + STR0186 , ;//DESCRICAO //"Perigo"###"Legislação"
						STR0031 + " + " + STR0186 , ;//DESCSPA //"Perigo"###"Legislação"
						STR0031 + " + " + STR0186 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Perigo"###"Legislação"
	aAdd( aSIX , { "TGB" , "2" , ;//INDICE//ORDEM
						"TGB_FILIAL+TGB_CODLEG" , ;//CHAVE
						STR0186 , ;//DESCRICAO //"Legislação"
						STR0186 , ;//DESCSPA //"Legislação"
						STR0186 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Legislação"
	
	//Pessoas Expostas ao Dano TGC - TAN
	aAdd( aSIX , { "TGC" , "1" , ;//INDICE//ORDEM
						"TGC_FILIAL+TGC_ORDEM+TGC_MAT" , ;//CHAVE
						STR0090+" + "+STR0141 , ;//DESCRICAO //"Ordem"###"Mat. Funcion"
						STR0090+" + "+STR0141 , ;//DESCSPA //"Ordem"###"Mat. Funcion"
						STR0090+" + "+STR0141 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Ordem"###"Mat. Funcion"
	aAdd( aSIX , { "TGC" , "2" , ;//INDICE//ORDEM
						"TGC_FILIAL+TGC_ORDEM+TGC_CODFUN" , ;//CHAVE
						STR0090+" + "+STR0139 , ;//DESCRICAO //"Ordem"###"Função"
						STR0090+" + "+STR0139 , ;//DESCSPA //"Ordem"###"Função"
						STR0090+" + "+STR0139 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Ordem"###"Função"
						
	//Histórico de Avaliações TGD - TAO
	aAdd( aSIX , { "TGD" , "1" , ;//INDICE//ORDEM
						"TGD_FILIAL+TGD_CODHIS+TGD_ORDEM" , ;//CHAVE
						STR0143+" + "+STR0090 , ;//DESCRICAO //"Histórico"###"Ordem"
						STR0143+" + "+STR0090 , ;//DESCSPA //"Histórico"###"Ordem"
						STR0143+" + "+STR0090 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Histórico"###"Ordem"
	aAdd( aSIX , { "TGD" , "2" , ;//INDICE//ORDEM
						"TGD_FILIAL+TGD_CODPER+TGD_CODDAN" , ;//CHAVE
						STR0031+" + "+STR0008 , ;//DESCRICAO //"Perigo"###"Dano"
						STR0031+" + "+STR0008 , ;//DESCSPA //"Perigo"###"Dano"
						STR0031+" + "+STR0008 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Perigo"###"Dano"
	aAdd( aSIX , { "TGD" , "3" , ;//INDICE//ORDEM
						 "TGD_FILIAL+TGD_ORDEM+TGD_CODHIS" , ;//CHAVE
						STR0090+" + "+STR0143 , ;//DESCRICAO //"Ordem"###"Histórico"
						STR0090+" + "+STR0143 , ;//DESCSPA //"Ordem"###"Histórico"
						STR0090+" + "+STR0143 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Ordem"###"Histórico"
	aAdd( aSIX , { "TGD" , "4" , ;//INDICE//ORDEM
						 "TGD_FILIAL+TGD_REAVAL" , ;//CHAVE
						STR0090+" "+"Reavaliação" , ;//DESCRICAO //"Ordem"###"Reavaliação"
						STR0090+" "+"Reavaliação" , ;//DESCSPA //"Ordem"###"Reavaliação"
						STR0090+" "+"Reavaliação" , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Ordem"###"Reavaliação"
	
	//Histórico Critérios Avaliação TGE - TAP
	aAdd( aSIX , { "TGE" , "1" , ;
						"TGE_FILIAL+TGE_CODHIS+TGE_ORDEM+TGE_CODAVA+TGE_CODOPC" , ;//CHAVE
						STR0143 + " + " + STR0090 + " + " + STR0056 + " + " + STR0084 , ;//DESCRICAO //"Histórico"###"Ordem"###"Avaliação"###"Opção"
						STR0143 + " + " + STR0090 + " + " + STR0056 + " + " + STR0084 , ;//DESCSPA //"Histórico"###"Ordem"###"Avaliação"###"Opção"
						STR0143 + " + " + STR0090 + " + " + STR0056 + " + " + STR0084 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Histórico"###"Ordem"###"Avaliação"###"Opção"
	aAdd( aSIX , { "TGE" , "2" , ;
						"TGE_FILIAL+TGE_CODAVA+TGE_CODOPC" , ;//CHAVE
						STR0056 + " + " + STR0084 , ;//DESCRICAO //"Avaliação"###"Opção"
						STR0056 + " + " + STR0084 , ;//DESCSPA //"Avaliação"###"Opção"
						STR0056 + " + " + STR0084 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Avaliação"###"Opção"
						
	//TCG
	aAdd( aSIX , { "TCG" , "1" , ;
						"TCG_FILIAL+TCG_CODMON+TCG_TIPRES+TCG_CODRES" , ;//CHAVE
						STR0160 + " + " + "Tipo" + " + " + STR0156 , ;//DESCRICAO //"Monitoramento"###"Responsável"
						STR0160 + " + " + STR0187 + " + " + STR0156 , ;//DESCSPA //"Monitoramento"###"Tipo"###"Responsável"
						STR0160 + " + " + STR0187 + " + " + STR0156 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Monitoramento"###"Tipo"###"Responsável"
	
	//Novas Tabelas de Multiplo Relacionamento
	//Planos de Ação da Análise TGF
	aAdd( aSIX , { "TGF" , "1" , ;
						"TGF_FILIAL+TGF_ANALIS+TGF_CODPLA" , ;//CHAVE
						STR0148 + " + " + STR0150 , ;//DESCRICAO //"Análise"###"Plano Ação"
						STR0148 + " + " + STR0150 , ;//DESCSPA //"Análise"###"Plano Ação"
						STR0148 + " + " + STR0150 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Análise"###"Plano Ação"
	//Planos Emergenciais da Análise TGG
	aAdd( aSIX , { "TGG" , "1" , ;
						"TGG_FILIAL+TGG_ANALIS+TGG_CODPLA" , ;//CHAVE
						STR0148 + " + " + STR0188 , ;//DESCRICAO //"Análise"###"Plano Emegencial"
						STR0148 + " + " + STR0188 , ;//DESCSPA //"Análise"###"Plano Emegencial"
						STR0148 + " + " + STR0188 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Análise"###"Plano Emegencial"
	//Objetivos da Análise TGH
	aAdd( aSIX , { "TGH" , "1" , ;
						"TGH_FILIAL+TGH_ANALIS+TGH_CODOBJ" , ;//CHAVE
						STR0148 + " + " + STR0158 , ;//DESCRICAO //"Análise"###"Objetivo"
						STR0148 + " + " + STR0158 , ;//DESCSPA //"Análise"###"Objetivo"
						STR0148 + " + " + STR0158 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Análise"###"Objetivo"
	//Monitoramentos da Análise TGI
	aAdd( aSIX , { "TGI" , "1" , ;
						"TGI_FILIAL+TGI_ANALIS+TGI_CODMON" , ;//CHAVE
						STR0148 + " + " + STR0160 , ;//DESCRICAO //"Análise"###"Monitoramento"
						STR0148 + " + " + STR0160 , ;//DESCSPA //"Análise"###"Monitoramento"
						STR0148 + " + " + STR0160 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Análise"###"Monitoramento"
	//Histórico
	//Planos de Ação da Análise TGJ
	aAdd( aSIX , { "TGJ" , "1" , ;
						"TGJ_FILIAL+TGJ_CODHIS+TGJ_ANALIS+TGJ_CODPLA" , ;//CHAVE
						STR0143 + " + " + STR0148 + " + " + STR0150  , ;//DESCRICAO //"Histórico"###"Análise"###"Plano Ação"
						STR0143 + " + " + STR0148 + " + " + STR0150  , ;//DESCSPA //"Histórico"###"Análise"###"Plano Ação"
						STR0143 + " + " + STR0148 + " + " + STR0150  , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Histórico"###"Análise"###"Plano Ação"
	//Planos Emergenciais da Análise TGK
	aAdd( aSIX , { "TGK" , "1" , ;
						"TGK_FILIAL+TGK_CODHIS+TGK_ANALIS+TGK_CODPLA" , ;//CHAVE
						STR0143 + " + " + STR0148 + " + " + STR0188 , ;//DESCRICAO //"Histórico"###"Análise"###"Plano Emegencial"
						STR0143 + " + " + STR0148 + " + " + STR0188 , ;//DESCSPA //"Histórico"###"Análise"###"Plano Emegencial"
						STR0143 + " + " + STR0148 + " + " + STR0188 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Histórico"###"Análise"###"Plano Emegencial"
	//Objetivos da Análise TGL
	aAdd( aSIX , { "TGL" , "1" , ;
						"TGL_FILIAL+TGL_CODHIS+TGL_ANALIS+TGL_CODOBJ" , ;//CHAVE
						STR0143 + " + " + STR0148 + " + " + STR0158 , ;//DESCRICAO //"Histórico"###"Análise"###"Objetivo"
						STR0143 + " + " + STR0148 + " + " + STR0158 , ;//DESCSPA //"Histórico"###"Análise"###"Objetivo"
						STR0143 + " + " + STR0148 + " + " + STR0158 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Histórico"###"Análise"###"Objetivo"
	//Monitoramentos da Análise TGM
	aAdd( aSIX , { "TGM" , "1" , ;
						"TGM_FILIAL+TGM_CODHIS+TGM_ANALIS+TGM_CODMON" , ;//CHAVE
						STR0143 + " + " + STR0148 + " + " + STR0160 , ;//DESCRICAO //"Histórico"###"Análise"###"Monitoramento"
						STR0143 + " + " + STR0148 + " + " + STR0160 , ;//DESCSPA //"Histórico"###"Análise"###"Monitoramento"
						STR0143 + " + " + STR0148 + " + " + STR0160 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Histórico"###"Análise"###"Monitoramento"
	
	//Formulas da Análise
	aAdd( aSIX , { "TGN" , "1" , ;
						"TGN_FILIAL+TGN_ANALIS+TGN_CODFOR" , ;//CHAVE
						STR0007 + " + " + STR0001 , ;//DESCRICAO //"Resultado Avaliação"###"Fórmula"
						STR0007 + " + " + STR0001 , ;//DESCSPA //"Resultado Avaliação"###"Fórmula"
						STR0007 + " + " + STR0001 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Resultado Avaliação"###"Fórmula"
	
	//Histócio Formulas da Análise TGO
	aAdd( aSIX , { "TGO" , "1" , ;
						"TGO_FILIAL+TGO_CODHIS+TGO_ANALIS+TGO_CODFOR" , ;//CHAVE
						STR0143 + " + " + STR0148 + " + " + STR0160 , ;//DESCRICAO //"Histórico"###"Análise"###"Monitoramento"
						STR0143 + " + " + STR0148 + " + " + STR0160 , ;//DESCSPA //"Histórico"###"Análise"###"Monitoramento"
						STR0143 + " + " + STR0148 + " + " + STR0160 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Histórico"###"Análise"###"Monitoramento"
	aAdd( aSIX , { "TGP" , "1" , ;
						"TGP_FILIAL+TGP_REVISA" , ;
						STR0025 + " + " + STR1255 , ;//X2_NOME // Filial###Reviões
						STR0025 + " + " + STR1255 , ;//X2_NOMESPA
						STR0025 + " + " + STR1255 , "S" , "S" , "" } )//X2_NOMEENG
											
	//Dano x Ocorrência					
	aAdd( aSIX , { "TCY" , "1" , ;
						"TCY_FILIAL+TCY_CODOCO+TCY_CODDAN" , ;//CHAVE
						STR0171 + " + " + STR0008 , ;//DESCRICAO //"Ocorrência"###"Dano"
						STR0171 + " + " + STR0008 , ;//DESCSPA //"Ocorrência"###"Dano"
						STR0171 + " + " + STR0008 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Ocorrência"###"Dano"
	aAdd( aSIX , { "TCY" , "2" , ;
						"TCY_FILIAL+TCY_CODDAN" , ;//CHAVE
						STR0008 , ;//DESCRICAO //"Dano"
						STR0008 , ;//DESCSPA //"Dano"
						STR0008 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Dano"
	
	//Acidentes
	aAdd( aSIX , { "TNC" , "C" , ;
						"TNC_FILIAL+TNC_ANALIS" , ;//CHAVE
						STR1234 , ;//DESCRICAO //"Acidente"
						STR1234 , ;//DESCSPA //"Acidente"
						STR1234 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Acidente"
	//---------------------
	// Utilizacao de SIX
	//---------------------
	aAdd( aSIX , { "TBG" , "1" , ;
						"TBG_FILIAL+TBG_CODPLA+TBG_SEQUEN+TBG_TIPQUE+TBG_CODCHK" , ;//CHAVE
						STR0178 + "+" + STR0187 + "+" + STR1232 , ;//DESCRICAO //"Plano + Sequencia + Tipo + CheckList"
						STR0178 + "+" + STR0187 + "+" + STR1232 , ;//DESCSPA //"Plano + Sequencia + Tipo + CheckList"
						STR0178 + "+" + STR0187 + "+" + STR1232 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Plano + Sequencia + Tipo + CheckList"
						
	aAdd( aSIX , { "TBQ" , "1" , ;
						"TBQ_FILIAL+TBQ_ORDEM+TBQ_PLANO+TBQ_TIPQUE+TBQ_CHKLIS" , ;//CHAVE
						STR1010 + "+" + STR0178 + "+" + STR0187 + "+" + STR1232 , ;//DESCRICAO //"Ordem + Plano + Tipo + CheckList"
						STR1010 + "+" + STR0178 + "+" + STR0187 + "+" + STR1232 , ;//DESCSPA //"Ordem + Plano + Tipo + CheckList"
						STR1010 + "+" + STR0178 + "+" + STR0187 + "+" + STR1232 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Ordem + Plano + Tipo + CheckList"						

	aAdd( aSX6,{ "MV_NG2OHSA", "C", STR1258,;//"Indica se utiliza norma OHSAS18001."
										STR1258,;
										STR1258,;
										STR0073, STR0073,	STR0073,; //"1=Sim;2=Não"
										,,,"2","2","2", "S" } )							
	//-----------------
	// Criacao de SX7
	//-----------------
	//Perigo
	aAdd( aSX7 , { "TG1_AGENTE" , "001" , ;//X7_CAMPO//X7_SEQUENC
						"TMA->TMA_NOMAGE" , "TG1_NOMAGE" , "P" , "S" , "TMA" , 1 , ; //X7_REGRA//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM
						"xFilial( 'TMA' ) + M->TG1_AGENTE" , "" , "S" } )//X7_CHAVE//X7_CONDIC//X7_PROPRI
	aAdd( aSX7 , { "TG1_FONTE" , "001" , ;//X7_CAMPO//X7_SEQUENC
						"TN7->TN7_NOMFON" , "TG1_NOMFON" , "P" , "S" , "TN7" , 1 , ; //X7_REGRA//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM 
						"xFilial( 'TN7' ) + M->TG1_FONTE" , "" , "S" } )//X7_CHAVE//X7_CONDIC//X7_PROPRI
	//Analise de Risco
	aAdd( aSX7 , { "TG6_CODPER" , "001" , ;//X7_CAMPO//X7_SEQUENC
						"TG1->TG1_DESCRI" , "TG6_NOMPER" , "P" , "S" , "TG1" , 1 , ; //X7_REGRA//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM
						"xFilial( 'TG1' ) + M->TG6_CODPER" , "" , "S" } )//X7_CHAVE//X7_CONDIC//X7_PROPRI
	aAdd( aSX7 , { "TG6_CODCLA" , "001" , ;//X7_CAMPO//X7_SEQUENC
						"TG4->TG4_DESCRI" , "TG6_NOMCLA" , "P" , "S" , "TG4" , 1 , ;//X7_REGRA//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM
						"xFilial( 'TG4' ) + M->TG6_CODCLA" , "" , "S" } )//X7_CHAVE//X7_CONDIC//X7_PROPRI
	/*aAdd( aSX7 , { "TG6_CODFOR" , "001" , ;//X7_CAMPO//X7_SEQUENC
						"SubStr( TG0->TG0_DESCRI , 1 , 20 )" , "TG6_DESFOR" , "P" , "S" , "TG0" , 1 , ;//X7_REGRA//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM
						"xFilial( 'TG0' ) + M->TG6_CODFOR" , "" , "S" } )//X7_CHAVE//X7_CONDIC//X7_PROPRI*/
	aAdd( aSX7 , { "TG6_CODDAN" , "001" , ;//X7_CAMPO//X7_SEQUENC
						"TG8->TG8_DESCRI" , "TG6_NOMDAN" , "P" , "S" , "TG8" , 1 , ;//X7_REGRA//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM
						"xFilial( 'TG8' ) + M->TG6_CODDAN" , "" , "S" } )//X7_CHAVE//X7_CONDIC//X7_PROPRI
	
	//Perigo x Avaliação
	aAdd( aSX7 , { "TG7_CODAVA" , "001" , ;//X7_CAMPO//X7_SEQUENC
						"TG2->TG2_DESCRI" , "TG7_NOMAVA" , "P" , "S" , "TG2" , 1 , ;//X7_REGRA//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM
						"xFilial( 'TG2' ) + M->TG7_CODAVA" , "" , "S" } )//X7_CHAVE//X7_CONDIC//X7_PROPRI
	
	//Dano x Requisito	
	aAdd( aSX7 , { "TGA_CODLEG" , "001" , ;//X7_CAMPO//X7_SEQUENC
						"TA0->TA0_EMENTA" , "TGA_EMENTA" , "P" , "S" , "TA0" , 1 , ;//X7_REGRA//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM
						"xFilial('TA0')+M->TGA_CODLEG" , "" , "S" } ) //X7_CHAVE//X7_CONDIC//X7_PROPRI
	
	//Perigo x Requisito
	aAdd( aSX7 , { "TGB_CODLEG" , "001" , ;//X7_CAMPO//X7_SEQUENC
						"TA0->TA0_EMENTA" , "TGB_EMENTA" , "P" , "S" , "TA0" , 1 , ;//X7_REGRA//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM
						"xFilial( 'TA0' ) + M->TGB_CODLEG" , "" , "S" } )//X7_CHAVE//X7_CONDIC//X7_PROPRI
	
	//Dano x Ocorrência
	aAdd( aSX7 , { "TCY_CODDAN" , "001" , ;//X7_CAMPO//X7_SEQUENC
						"TG8->TG8_DESCRI" , "TCY_DESCRI" , "P" , "S" , "TG8" , 1 , ;//X7_REGRA//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM
						"xFilial( 'TG8' ) + M->TCY_CODDAN" , "" , "S" } )//X7_CHAVE//X7_CONDIC//X7_PROPRI
						
	//Monitoramento
	aAdd( aSX7 , { "TCD_CODPER" , "001" , ;//X7_CAMPO//X7_SEQUENC
						"TG1->TG1_DESCRI" , "TCD_NOMPER" , "P" , "S" , "TG1" , 1 , ;//X7_REGRA//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM
						"xFilial( 'TG1' ) + M->TCD_CODPER" , "" , "S" } )//X7_CHAVE//X7_CONDIC//X7_PROPRI
	aAdd( aSX7 , { "TCD_CODDAN" , "001" , ;//X7_CAMPO//X7_SEQUENC
						"TG8->TG8_DESCRI" , "TCD_DESDAN" , "P" , "S" , "TG8" , 1 , ;//X7_REGRA//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM
						"xFilial( 'TG8' ) + M->TCD_CODDAN" , "" , "S" } )//X7_CHAVE//X7_CONDIC//X7_PROPRI
						
	//Oport. Melhoria
	aAdd( aSX7 , { "TCO_CODDAN" , "001" , ;//X7_CAMPO//X7_SEQUENC
						"TG8->TG8_DESCRI" , "TCO_DESDAN" , "P" , "S" , "TG8" , 1 , ;//X7_REGRA//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM
						"xFilial( 'TG8' ) + M->TCO_CODDAN" , "" , "S" } )//X7_CHAVE//X7_CONDIC//X7_PROPRI
	aAdd( aSX7 , { "TCO_CODFUN" , "001" , ;//X7_CAMPO//X7_SEQUENC
						"SRA->RA_NOME" , "TCO_NOMFUN" , "P" , "S" , "SRA" , 1 , ;//X7_REGRA//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM
						"xFilial( 'SRA' ) + M->TCO_CODFUN" , "" , "S" } )//X7_CHAVE//X7_CONDIC//X7_PROPRI
											
	//Acidente
	aAdd( aSX7 , { "TNC_NUMRIS" , "001" , ;//X7_CAMPO//X7_SEQUENC
						"TG6->TG6_ORDEM" , "TNC_ANALIS" , "P" , "S" , "TG6" , 6 , ;//X7_REGRA//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM
						"xFilial( 'TG6' ) + M->TNC_NUMRIS" , "" , "S" } )//X7_CHAVE//X7_CONDIC//X7_PROPRI
	
	//Planos de Ação da Análise
	aAdd( aSX7 , { "TGF_CODPLA" , "001" , ;//X7_CAMPO//X7_SEQUENC
						"TAA->TAA_NOME" , "TGF_DESCRI" , "P" , "S" , "TAA" , 1 , ;//X7_REGRA//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM
						"xFilial( 'TAA' ) + M->TGF_CODPLA" , "" , "S" } )//X7_CHAVE//X7_CONDIC//X7_PROPRI
	aAdd( aSX7 , { "TGF_CODPLA" , "002" , ;//X7_CAMPO//X7_SEQUENC
						"TAA->TAA_DTIMPL" , "TGF_DTIMPL" , "P" , "S" , "TAA" , 1 , ;//X7_REGRA//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM
						"xFilial( 'TAA' ) + M->TGF_CODPLA" , "" , "S" } )//X7_CHAVE//X7_CONDIC//X7_PROPRI

	
	//Planos Emergenciais da Análise
	aAdd( aSX7 , { "TGG_CODPLA" , "001" , ;//X7_CAMPO//X7_SEQUENC
						"TBB->TBB_DESPLA" , "TGG_DESCRI" , "P" , "S" , "TBB" , 1 , ;//X7_REGRA//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM
						"xFilial( 'TBB' ) + M->TGG_CODPLA" , "" , "S" } )//X7_CHAVE//X7_CONDIC//X7_PROPRI
	aAdd( aSX7 , { "TGG_CODPLA" , "002" , ;//X7_CAMPO//X7_SEQUENC
						"QAA->QAA_NOME" , "TGG_RESPON" , "P" , "S" , "QAA" , 1 , ;//X7_REGRA//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM
						"xFilial( 'QAA' ) + NGSEEK( 'TBB' , M->TGG_CODPLA , 1 , 'TBB_RESPON' )" , "" , "S" } )//X7_CHAVE//X7_CONDIC//X7_PROPRI
						

	//Objetivos da Análise
	aAdd( aSX7 , { "TGH_CODOBJ" , "001" , ;//X7_CAMPO//X7_SEQUENC
						"TBH->TBH_DESCRI" , "TGH_DESCRI" , "P" , "S" , "TBH" , 1 , ;//X7_REGRA//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM
						"xFilial( 'TBH' ) + M->TGH_CODOBJ" , "" , "S" } )//X7_CHAVE//X7_CONDIC//X7_PROPRI	
	
	//Monitoramentos da Análise
	aAdd( aSX7 , { "TGI_CODMON" , "001" , ;//X7_CAMPO//X7_SEQUENC
						"TCD->TCD_DESCRI" , "TGI_DESCRI" , "P" , "S" , "TCD" , 1 , ;//X7_REGRA//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM
						"xFilial( 'TCD' ) + M->TGI_CODMON" , "" , "S" } )//X7_CHAVE//X7_CONDIC//X7_PROPRI

	//Medicoes - TCH_CODPLA
	aAdd( aSX7 , { "TCH_CODPLA" , "001" , ;//X7_CAMPO//X7_SEQUENC
						"TAA->TAA_NOME" , "TCH_DESPLA" , "P" , "S" , "TAA" , 1 , ;//X7_REGRA//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM
						"xFilial( 'TAA' ) + M->TCH_CODPLA" , "" , "S" } )//X7_CHAVE//X7_CONDIC//X7_PROPRI
						
	aArea := GetArea()
	dbSelectArea( "SX7" )					
	dbSetOrder( 1 )
	IF dbSeek( "TCG_CODRES" )
		RecLock( "SX7" , .F. )
		SX7->( dbDelete() )
		SX7->( MsUnLock() )
	EndIf
	RestArea( aArea )
	//---------------------
	// Utilizacao de SX7
	//---------------------
	
	//-----------------
	// Criacao de SX9
	//-----------------
	//Formula
	aAdd( aSX9 , { "TG0" , "" , "TGN" , "TG0_CODFOR"            , "TGN_CODFOR"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG0" , "" , "TGO" , "TG0_CODFOR"            , "TGO_CODFOR"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	
	//Perigo
	aAdd( aSX9 , { "TG1" , "" , "TG5" , "TG1_CODPER"            , "TG5_CODPER"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG1" , "" , "TG6" , "TG1_CODPER"            , "TG6_CODPER"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG1" , "" , "TG9" , "TG1_CODPER"            , "TG9_CODPER"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG1" , "" , "TGB" , "TG1_CODPER"            , "TGB_CODPER"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG1" , "" , "TGD" , "TG1_CODPER"            , "TGD_CODPER"            , "S" , "1" , "N" , "" , "S" , ""  } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG1" , "" , "TCD" , "TG1_CODPER"            , "TCD_PERIGO"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	
	//Criterios de Avaliacao do Perigo	
	aAdd( aSX9 , { "TG2" , "" , "TG3" , "TG2_CODAVA"            , "TG3_CODAVA"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG2" , "" , "TG5" , "TG2_CODAVA"            , "TG5_CODAVA"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG2" , "" , "TG7" , "TG2_CODAVA"            , "TG7_CODAVA"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	
	//Opções de Avaliação do Perigo
	aAdd( aSX9 , { "TG3" , "" , "TG5" , "TG3_CODAVA+TG3_CODOPC" , "TG5_CODAVA+TG5_CODOPC" , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG3" , "" , "TG7" , "TG3_CODAVA+TG3_CODOPC" , "TG7_CODAVA+TG7_CODOPC" , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE

	//Classes	
	aAdd( aSX9 , { "TG4" , "" , "TG6" , "TG4_CODCLA"            , "TG6_CODCLA"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG4" , "" , "TGD" , "TG4_CODCLA"            , "TGD_CODCLA"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	
	//Analise de Risco
	aAdd( aSX9 , { "TG6" , "" , "TGC" , "TG6_ORDEM"             , "TGC_ORDEM"             , "S" , "1" , "N" , "" , "S" , "S"  } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG6" , "" , "TGF" , "TG6_ORDEM"             , "TGF_ANALIS"            , "S" , "1" , "N" , "" , "S" , "S"  } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG6" , "" , "TGG" , "TG6_ORDEM"             , "TGF_ANALIS"            , "S" , "1" , "N" , "" , "S" , "S"  } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG6" , "" , "TGH" , "TG6_ORDEM"             , "TGH_ANALIS"            , "S" , "1" , "N" , "" , "S" , "S"  } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG6" , "" , "TGI" , "TG6_ORDEM"             , "TGI_ANALIS"            , "S" , "1" , "N" , "" , "S" , "S"  } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG6" , "" , "TGJ" , "TG6_ORDEM"             , "TGJ_ANALIS"            , "S" , "1" , "N" , "" , "S" , "S"  } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG6" , "" , "TGK" , "TG6_ORDEM"             , "TGK_ANALIS"            , "S" , "1" , "N" , "" , "S" , "S"  } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG6" , "" , "TGL" , "TG6_ORDEM"             , "TGL_ANALIS"            , "S" , "1" , "N" , "" , "S" , "S"  } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG6" , "" , "TGM" , "TG6_ORDEM"             , "TGM_ANALIS"            , "S" , "1" , "N" , "" , "S" , "S"  } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG6" , "" , "TNC" , "TG6_ORDEM"             , "TNC_ANALIS"            , "S" , "1" , "N" , "" , "S" , "S"  } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG6" , "" , "TGN" , "TG6_ORDEM"             , "TGN_ANALIS"            , "S" , "1" , "N" , "" , "S" , "S"  } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG6" , "" , "TGO" , "TG6_ORDEM"             , "TGO_ANALIS"            , "S" , "1" , "N" , "" , "S" , "S"  } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
		
	aArea := GetArea()
	dbSelectArea( "SX9" )
	dbSetOrder( 1 )
	dbSeek( "TG6" )
	While SX9->X9_DOM == "TG6"
	    RecLock( "SX9" , .F. )
	    dbDelete()
	    SX9->( MsUnLock() )
		SX9->( dbSkip() )
	End
	RestArea( aArea )
	
	//Dano
	aAdd( aSX9 , { "TG8" , "" , "TG6" , "TG8_CODDAN"            , "TG6_CODDAN"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG8" , "" , "TGA" , "TG8_CODDAN"            , "TGA_CODDAN"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG8" , "" , "TGD" , "TG8_CODDAN"            , "TGD_CODDAN"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG8" , "" , "TCD" , "TG8_CODDAN"            , "TCD_CODDAN"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG8" , "" , "TCO" , "TG8_CODDAN"            , "TCO_CODDAN"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG8" , "" , "TCY" , "TG8_CODDAN"            , "TCY_CODDAN"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	
	//Histórico de Avaliações TGD - TAO
	aAdd( aSX9 , { "TGD" , "" , "TGC" , "TGD_CODHIS"             , "TGC_ORDEM"             , "S" , "1" , "N" , "" , "S" , "S"  } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TGD" , "" , "TG6" , "TGD_CODHIS"             , "TG6_ORDEM"             , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
			
	//Revisoes
	aAdd( aSX9 , { "TGP" , "" , "TG6" , "TGP_REVISA"            , "TG6_REVISA"            , "S" , "1" , "N" , "" , "S" , "S"  } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TGP" , "" , "TGD" , "TGP_REVISA"            , "TGD_REVISA"            , "S" , "1" , "N" , "" , "S" , "S"  } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
			
	//Requisitos
	aAdd( aSX9 , { "TA0" , "" , "TGA" , "TA0_CODLEG"            , "TGA_CODLEG"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TA0" , "" , "TGB" , "TA0_CODLEG"            , "TGB_CODLEG"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	
	//Estrutura	
	aAdd( aSX9 , { "TAF" , "" , "TG6" , "TAF_CODEST"            , "TG6_CODEST"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TAF" , "" , "TG6" , "TAF_CODEST+TAF_CODNIV" , "TG6_CODEST+TG6_CODNIV" , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TAF" , "" , "TG9" , "TAF_CODEST"            , "TG9_CODEST"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TAF" , "" , "TG9" , "TAF_CODEST+TAF_CODNIV" , "TG9_CODEST+TG9_CODNIV" , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TAF" , "" , "TG9" , "TAF_CODEST+TAF_NIVSUP" , "TG9_CODEST+TG9_NIVSUP" , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TAF" , "" , "TGD" , "TAF_CODEST"            , "TGD_CODEST"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TAF" , "" , "TGD" , "TAF_CODEST+TAF_CODNIV" , "TGD_CODEST+TGD_CODNIV" , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	
	//Objetivos
	aAdd( aSX9 , { "TBH" , "" , "TG6" , "TBH_CODOBJ"            , "TG6_CODOBJ"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TBH" , "" , "TGD" , "TBH_CODOBJ"            , "TGD_CODOBJ"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TBH" , "" , "TGH" , "TBH_CODOBJ"            , "TGH_CODOBJ"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TBH" , "" , "TGL" , "TBH_CODOBJ"            , "TGL_CODOBJ"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE

	//Plano de Ação
	aAdd( aSX9 , { "TAA" , "" , "TGD" , "TAA_CODPLA"            , "TGD_CODPLA"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TAA" , "" , "TGF" , "TAA_CODPLA"            , "TGF_CODPLA"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TAA" , "" , "TGJ" , "TAA_CODPLA"            , "TGJ_CODPLA"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	
	//Plano Emergencial
	aAdd( aSX9 , { "TBB" , "" , "TGD" , "TBB_CODPLA"            , "TGD_CODEME"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TBB" , "" , "TGG" , "TBB_CODPLA"            , "TGG_CODPLA"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TBB" , "" , "TGK" , "TBB_CODPLA"            , "TGK_CODPLA"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	
	//Função
	aAdd( aSX9 , { "SRJ" , "" , "TGC" , "RJ_FUNCAO"             , "TGC_CODFUN"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	
	//Funcionário
	aAdd( aSX9 , { "SRA" , "" , "TGC" , "RA_MAT"                , "TGC_MAT"               , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "SRA" , "" , "TCO" , "RA_MAT"                , "TCO_CODFUN"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	
	//Riscos
	aAdd( aSX9 , { "TN0" , "" , "TG6" , "TN0_NUMRIS"            , "TG6_NUMRIS"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TN0" , "" , "TGD" , "TN0_NUMRIS"            , "TGD_NUMRIS"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	
	//Acidentes
	aAdd( aSX9 , { "TNC" , "" , "TBV" , "TNC_OCOPLA"            , "TBV_CODOCO"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	
	//Monitoramento
	aAdd( aSX9 , { "TCD" , "" , "TGI" , "TCD_CODIGO"            , "TGI_CODMON"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TCD" , "" , "TGM" , "TCD_CODIGO"            , "TGM_CODMON"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	
	//Fontes
	aAdd( aSX9 , { "TN7" , "" , "TG1" , "TN7_FONTE"             , "TG1_FONTE"             , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	
	//Agentes
	aAdd( aSX9 , { "TMA" , "" , "TG1" , "TMA_AGENTE"            , "TG1_AGENTE"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	
	//Unidade de Medida
	aAdd( aSX9 , { "SX5" , "" , "TG1" , "X5_TABELA+X5_CHAVE"    , "'62'+TG1_UNIMED"       , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	//---------------------
	// Utilizacao de SX9
	//---------------------
	
	//-----------------
	// Criacao de SXB
	//-----------------	
	//Perigos TG1 - TA4	
	aAdd( aSXB , { "TG1" , "1" , "01" , "DB" , STR0002	, STR0002       , STR0002       , "TG1"                     } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Perigos"###"Perigos"###"Perigos"
	aAdd( aSXB , { "TG1" , "2" , "01" , "01" , STR0189	, STR0189        , STR0189        , ""                        } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Código"###"Código"###"Código"
	aAdd( aSXB , { "TG1" , "2" , "02" , "02" , STR0033	, STR0033     , STR0033     , ""                        } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Descrição"###"Descrição"###"Descrição"
	aAdd( aSXB , { "TG1" , "3" , "01" , "01" , STR0190	, STR0190 , STR0190 , "01"                      } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Cadastra Novo"###"Cadastra Novo"###"Cadastra Novo"
	aAdd( aSXB , { "TG1" , "4" , "01" , "01" , STR0002	, STR0002       , STR0002       , "TG1_CODPER"              } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Perigos"###"Perigos"###"Perigos"
	aAdd( aSXB , { "TG1" , "4" , "01" , "02" , STR0033	, STR0033     , STR0033     , "TG1_DESCRI"              } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Descrição"###"Descrição"###"Descrição"
	aAdd( aSXB , { "TG1" , "5" , "01" , ""   , ""              , ""              , ""              , "TG1->TG1_CODPER"         } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM
	
	//Criterios de Avaliacao do Perigo TG2 - TA6
	aAdd( aSXB , { "TG2" , "1" , "01" , "DB" , STR0191  , STR0192 , STR0191  , "TG2"                     } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Aval. Perigo"###"Avali. Perigo"###"Aval. Perigo"
	aAdd( aSXB , { "TG2" , "2" , "01" , "01" , STR0189        , STR0189        , STR0189        , ""                        } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Código"###"Código"###"Código"
	aAdd( aSXB , { "TG2" , "2" , "02" , "02" , STR0033     , STR0033     , STR0033     , ""                        } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Descrição"###"Descrição"###"Descrição"
	aAdd( aSXB , { "TG2" , "4" , "01" , "01" , STR0056     , STR0056     , STR0056     , "TG2_CODAVA"              } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Avaliação"###"Avaliação"###"Avaliação"
	aAdd( aSXB , { "TG2" , "4" , "02" , "02" , STR0033     , STR0033     , STR0033     , "TG2_DESCRI" } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Descrição"###"Descrição"###"Descrição"
	aAdd( aSXB , { "TG2" , "5" , "01" , ""   , ""              , ""              , ""              , "TG2->TG2_CODAVA"         } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM

	//Classes TG4 - TA8
	aAdd( aSXB , { "TG4" , "1" , "01" , "DB" , STR0005       , STR0005       , STR0005       , "TG4"                     } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Classes"###"Classes"###"Classes"
	aAdd( aSXB , { "TG4" , "2" , "01" , "01" , STR0189        , STR0189        , STR0189        , ""                        } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Código"###"Código"###"Código"
	aAdd( aSXB , { "TG4" , "2" , "02" , "02" , STR0033     , STR0033     , STR0033     , ""                        } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Descrição"###"Descrição"###"Descrição"
	aAdd( aSXB , { "TG4" , "3" , "01" , "01" , STR0190 , STR0190 , STR0190 , "01"                      } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Cadastra Novo"###"Cadastra Novo"###"Cadastra Novo"
	aAdd( aSXB , { "TG4" , "4" , "01" , "01" , STR0005       , STR0005       , STR0005       , "TG4_CODCLA"              } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Classes"###"Classes"###"Classes"
	aAdd( aSXB , { "TG4" , "4" , "02" , "02" , STR0033     , STR0033     , STR0033     , "TG4_DESCRI" } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Descrição"###"Descrição"###"Descrição"
	aAdd( aSXB , { "TG4" , "5" , "01" , ""   , ""              , ""              , ""              , "TG4->TG4_CODCLA"         } ) //XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM
	
	//Análise TG6 - TAB
	aAdd( aSXB , { "TG6" , "1" , "01" , "DB" , STR0148       , STR0148       , STR0148       , "TG6"                  							} )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Análise"###"Análise"###"Análise"
	aAdd( aSXB , { "TG6" , "2" , "01" , "01" , STR0148       , STR0148       , STR0148       , ""                						        } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Análise"###"Análise"###"Análise"
	aAdd( aSXB , { "TG6" , "4" , "01" , "01" , STR0148       , STR0148       , STR0148       , "TG6_ORDEM"              						} )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Análise"###"Análise"###"Análise"
	aAdd( aSXB , { "TG6" , "4" , "01" , "02" , STR0031       , STR0031       , STR0031       , "NGSEEK('TG1',TG6->TG6_CODPER,1,'TG1_DESCRI')"	} )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Perigo"###"Perigo"###"Perigo"
	aAdd( aSXB , { "TG6" , "4" , "01" , "03" , STR0008       , STR0008       , STR0008       , "NGSEEK('TG8',TG6->TG6_CODDAN,1,'TG8_DESCRI')"	} )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Dano"###"Dano"###"Dano"
	aAdd( aSXB , { "TG6" , "5" , "01" , ""   , ""            , ""            , ""            , "TG6->TG6_ORDEM"         						} ) //XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM
	
	//Dano TG8 - TAE
	aAdd( aSXB , { "TG8" , "1" , "01" , "DB" , STR0008          , STR0008          , STR0008          , "TG8"                     } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Dano"###"Dano"###"Dano"
	aAdd( aSXB , { "TG8" , "2" , "01" , "01" , STR0189        , STR0189        , STR0189        , ""                        } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Código"###"Código"###"Código"
	aAdd( aSXB , { "TG8" , "2" , "02" , "02" , STR0033     , STR0033     , STR0033     , ""                        } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Descrição"###"Descrição"###"Descrição"
	aAdd( aSXB , { "TG8" , "3" , "01" , "01" , STR0190 , STR0190 , STR0190 , "01"                      } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Cadastra Novo"###"Cadastra Novo"###"Cadastra Novo"
	aAdd( aSXB , { "TG8" , "4" , "01" , "01" , STR0008          , STR0008          , STR0008          , "TG8_CODDAN"              } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Dano"###"Dano"###"Dano"
	aAdd( aSXB , { "TG8" , "4" , "01" , "02" , STR0033     , STR0033     , STR0033     , "TG8_DESCRI"              } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Descrição"###"Descrição"###"Descrição"
	aAdd( aSXB , { "TG8" , "5" , "01" , ""   , ""              , ""              , ""              , "TG8->TG8_CODDAN"         } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM
	
	//Revisao
	//
	aAdd( aSXB , { "TGP" , "1" , "01" , "DB" , STR1255 , STR1255 , STR1255 , "TGP"                     } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Revisao"###"Revisao"###"Revisao"
	aAdd( aSXB , { "TGP" , "2" , "01" , "01" , STR1255 , STR1255 , STR1255 , ""                        } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Revisao"###"Revisao"###"Revisao"
	aAdd( aSXB , { "TGP" , "2" , "02" , "02" , STR0033 , STR0033 , STR0033 , ""                        } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Descrição"###"Descrição"###"Descrição"
	aAdd( aSXB , { "TGP" , "3" , "01" , "01" , STR0190 , STR0190 , STR0190 , "01"                      } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Cadastra Novo"###"Cadastra Novo"###"Cadastra Novo"
	aAdd( aSXB , { "TGP" , "4" , "01" , "01" , STR1255 , STR1255 , STR1255 , "TGP_REVISA"              } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Revisao"###"Revisao"###"Revisao"
	aAdd( aSXB , { "TGP" , "4" , "01" , "02" , STR0033 , STR0033 , STR0033 , "TGP_DESCRI"              } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Descrição"###"Descrição"###"Descrição"
	aAdd( aSXB , { "TGP" , "4" , "02" , "01" , STR0033 , STR0033 , STR0033 , "TGP_DESCRI"              } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Descrição"###"Descrição"###"Descrição"
	aAdd( aSXB , { "TGP" , "4" , "02" , "02" , STR1255 , STR1255 , STR1255 , "TGP_REVISA"              } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Revisao"###"Revisao"###"Revisao"
	aAdd( aSXB , { "TGP" , "5" , "01" , ""   , ""      , ""      , ""      , "TGP->TGP_REVISA"         } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM

	dbSelectArea( "SXB" )
	dbSetOrder( 1 )
	If dbSeek( "TGP" + Space( 3 ) + "1" )
		RecLock( "SXB" , .F. )
		SXB->XB_CONTEM := "TGP"
		SXB->( MsUnLock() )
	EndIf
	
	//Ocorrencia Plano Emerg. - TBV
	aAdd( aSXB , { "TBV" , "1" , "01" , "DB" , STR0171       , STR0171       , STR0171       , "TBV"                     } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Ocorrrência"###"Ocorrrência"###"Ocorrrência"
	aAdd( aSXB , { "TBV" , "2" , "01" , "01" , STR0171        , STR0171        , STR0171        , ""                        } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Ocorrrência"###"Ocorrrência"###"Ocorrrência"
	aAdd( aSXB , { "TBV" , "4" , "01" , "01" , STR0171       , STR0171       , STR0171       , "TBV_CODOCO"              } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Ocorrrência"###"Ocorrrência"###"Ocorrrência"
	aAdd( aSXB , { "TBV" , "4" , "01" , "02" , STR0302       , STR0302       , STR0302       , "TBV_DATA"              } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Data"###"Data"###"Data"
	aAdd( aSXB , { "TBV" , "4" , "01" , "03" , STR0303       , STR0303       , STR0303       , "TBV_HORA"              } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Hora"###"Hora"###"Hora"
	aAdd( aSXB , { "TBV" , "5" , "01" , ""   , ""              , ""              , ""              , "TBV->TBV_CODOCO"         } ) //XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM
	
	//Criterios de Controle por Monitoramento
	aAdd( aSXB , { "TCCMON" , "1" , "01" , "DB" , STR0193 , STR0193 , STR0193 , "TCC" } ) //"Criterio de Controle"###"Criterio de Controle"###"Criterio de Controle"
	aAdd( aSXB , { "TCCMON" , "2" , "01" , "01" , STR0194 , STR0194 , STR0194 , "" } ) //"Codigo"###"Codigo"###"Codigo"
	aAdd( aSXB , { "TCCMON" , "2" , "02" , "02" , STR0048 , STR0048 , STR0048 , "" } ) //"Descricao"###"Descricao"###"Descricao"
	aAdd( aSXB , { "TCCMON" , "3" , "01" , "01" , STR0190 , STR0190 , STR0190 , "01" } ) //"Cadastra Novo"###"Cadastra Novo"###"Cadastra Novo"
	aAdd( aSXB , { "TCCMON" , "4" , "01" , "01" , STR0194 , STR0194 , STR0194 , "TCC_CODIGO" } ) //"Codigo"###"Codigo"###"Codigo"
	aAdd( aSXB , { "TCCMON" , "4" , "01" , "02" , STR0048 , STR0048 , STR0048 , "TCC_DESCRI" } ) //"Descricao"###"Descricao"###"Descricao"
	aAdd( aSXB , { "TCCMON" , "4" , "02" , "01" , STR0048 , STR0048 , STR0048 , "TCC_DESCRI" } ) //"Descricao"###"Descricao"###"Descricao"
	aAdd( aSXB , { "TCCMON" , "4" , "02" , "02" , STR0194 , STR0194 , STR0194 , "TCC_CODIGO" } ) //"Codigo"###"Codigo"###"Codigo"
	aAdd( aSXB , { "TCCMON" , "5" , "01" , "" , "" , "" , "" , "TCC->TCC_CODIGO" } )
	aAdd( aSXB , { "TCCMON" , "6" , "01" , "" , "" , "" , "" , "SGA400SXB()" } )
	
    aArea := GetArea()
    dbSelectArea( "SXB" )
    dbSetOrder( 1 )
    If dbSeek( Padr( "TBH" , Len( SXB->XB_ALIAS ) ) + "5" )
     	RecLock( "SXB" , .F. )
     	SXB->XB_CONTEM := "TBH->TBH_CODOBJ"
     	SXB->( MsUnLock() )    
    EndIf
    dbSelectArea( "SXB" )
    dbSetOrder( 1 )
    If dbSeek( Padr( "TAA" , Len( SXB->XB_ALIAS ) ) + "3" )
     	RecLock( "SXB" , .F. )
     	dbDelete()
     	SXB->( MsUnLock() )    
    EndIf
    dbSelectArea( "SXB" )
    dbSetOrder( 1 )
    If dbSeek( Padr( "TCCMON" , Len( SXB->XB_ALIAS ) ) + "6" )
     	RecLock( "SXB" , .F. )
     	dbDelete()
     	SXB->( MsUnLock() )    
    EndIf
    dbSelectArea( "SXB" )
    dbSetOrder( 1 )
    If dbSeek( Padr( "TBV" , Len( SXB->XB_ALIAS ) ) )
    	While SXB->( !Eof() ) .And. SXB->XB_ALIAS == Padr( "TBV" , Len( SXB->XB_ALIAS ) )
	     	RecLock( "SXB" , .F. )
	     	dbDelete()
	     	SXB->( MsUnLock() )
	    	SXB->( dbSkip() )
	    End    
    EndIf
    dbSelectArea( "SXB" )
    dbSetOrder( 1 )
    If !dbSeek( Padr( "TG6" , Len( SXB->XB_ALIAS ) ) + "40102" )
     	dbSeek( Padr( "TG6" , Len( SXB->XB_ALIAS ) ) )
     	While SXB->( !Eof() ) .And. SXB->XB_ALIAS == Padr( "TG6" , Len( SXB->XB_ALIAS ) )
	     	RecLock( "SXB" , .F. )
	     	dbDelete()
	     	SXB->( MsUnLock() )
	    	SXB->( dbSkip() )
	    End   
    EndIf
    RestArea( aArea )
	//---------------------
	// Utilizacao de SXB
	//---------------------
	
	//-----------------
	// Criacao de HELP
	//-----------------	
	//Perigos TG1 - TA4
	aAdd( aHelp , { "TG1_FILIAL" , STR0195 } )//CAMPO//DESCRICAO //"Filial do sistema."
	aAdd( aHelp , { "TG1_CODPER" , STR0199 } )//CAMPO//DESCRICAO //"Código de identificação do perigo."
	aAdd( aHelp , { "TG1_DESCRI" , STR0200 } )//CAMPO//DESCRICAO //"Descrição do perigo."
	aAdd( aHelp , { "TG1_AGENTE" , STR0201 } )//CAMPO//DESCRICAO //"Código do agente do Perigo."
	aAdd( aHelp , { "TG1_NOMAGE" , STR0202 } )//CAMPO//DESCRICAO //"Nome do agente."
	aAdd( aHelp , { "TG1_FONTE"  , STR0203 } )//CAMPO//DESCRICAO //"C´digo da Fonte Geradora do Perigo."
	aAdd( aHelp , { "TG1_NOMFON" , STR0204 } )//CAMPO//DESCRICAO //"Nome da Fonte Geradora."
	aAdd( aHelp , { "TG1_UNIMED" , STR0205 } )//CAMPO//DESCRICAO //"Unidade de Medição do Risco."
	aAdd( aHelp , { "TG1_OBSERV" , STR0206 } )//CAMPO//DESCRICAO //"Observações Gerais."
		
	//Criterios de Avaliacao do Perigo TG2 - TA6
	aAdd( aHelp , { "TG2_FILIAL" , STR0195 } )//CAMPO//DESCRICAO //"Filial do sistema."
	aAdd( aHelp , { "TG2_CODAVA" , STR0207 } )//CAMPO//DESCRICAO //"Código de identificação da avaliação."
	aAdd( aHelp , { "TG2_DESCRI" , STR0208 } )//CAMPO//DESCRICAO //"Descrição da avaliação. Trata-se do texto que indica o que será avaliado."
	aAdd( aHelp , { "TG2_TIPO"   , STR0209 } )//CAMPO//DESCRICAO //"Definição dos critérios se é para dano ou para perigo."
	aAdd( aHelp , { "TG2_TITULO" , STR0210 } )//CAMPO//DESCRICAO //"Titulo referente ao tipo de avaliação. Se tipo de avaliação for dano o titulo será Avaliação. Se for perigo será Caracterização."
	aAdd( aHelp , { "TG2_PESO"   , STR0211 } )//CAMPO//DESCRICAO //"Peso total da avaliação."
	aAdd( aHelp , { "TG2_MSBLQL" , STR1237 } )//CAMPO//DESCRICAO //"Indica se a avaliação está bloqueado."
	
	//Opções de Avaliação do Perigo TG3 - TA7
	aAdd( aHelp , { "TG3_FILIAL" , STR0195 } )//CAMPO//DESCRICAO //"Filial do sistema."
	aAdd( aHelp , { "TG3_CODAVA" , STR0212 } )//CAMPO//DESCRICAO //"Código de identificação do critério de avaliação."
	aAdd( aHelp , { "TG3_CODOPC" , STR0213 } )//CAMPO//DESCRICAO //"Código de identificação da opção da avaliação."
	aAdd( aHelp , { "TG3_OPCAO"  , STR0214 } )//CAMPO//DESCRICAO //"Nome da opção. Trata-se da resposta a avaliação."
	aAdd( aHelp , { "TG3_PESO"   , STR0215 } )//CAMPO//DESCRICAO //"Percentual do peso total da avaliação que será usado quando se escolher essa resposta."
	aAdd( aHelp , { "TG3_MSBLQL" , STR1238 } )//CAMPO//DESCRICAO //"Indica se o critério de avaliação está bloqueado."
	
	//Classes TG4 - TA8	
	aAdd( aHelp , { "TG4_FILIAL" , STR0195 } )//CAMPO//DESCRICAO //"Filial do sistema."
	aAdd( aHelp , { "TG4_CODCLA" , STR0216 } )//CAMPO//DESCRICAO //"Código de identificação da classe."
	aAdd( aHelp , { "TG4_DESCRI" , STR0217 } )//CAMPO//DESCRICAO //"Descrição da classe. Trata-se do texto que indicará a descrição da significância da avaliação."
	aAdd( aHelp , { "TG4_LIMMIN" , STR0218 } )//CAMPO//DESCRICAO //"Peso mínimo para entrar nessa classificação."
	aAdd( aHelp , { "TG4_LIMMAX" , STR0219 } )//CAMPO//DESCRICAO //"Peso máximo para entrar nessa classificação."
	aAdd( aHelp , { "TG4_PLANAC" , STR0220 } )//CAMPO//DESCRICAO //"Informe se a classe necessita de plano de ação."
	aAdd( aHelp , { "TG4_PLANEM" , STR0221 } )//CAMPO//DESCRICAO //"Informe se a classe necessita de plano emergencial."
	aAdd( aHelp , { "TG4_OBJETI" , STR0222 } )//CAMPO//DESCRICAO //"Indica se exige vincular um objetivo quando a análise atingir esta classe."
	aAdd( aHelp , { "TG4_RISCO"  , STR0223 } )//CAMPO//DESCRICAO //"Indica se gera um risco quando a análise atingir esta classe."
	aAdd( aHelp , { "TG4_MONITO" , STR0224 } )//CAMPO//DESCRICAO //"Indica se exige vincular um monitoramento quando a análise atingir esta classe."
	aAdd( aHelp , { "TG4_REAVAL" , STR1259 } )//CAMPO//DESCRICAO //“Indica se a classe precisará de reavaliação do Perigo x Dano caso seja atingida”

	//Avaliação x Perigo TG5 - TA9
	aAdd( aHelp , { "TG5_FILIAL" , STR0195 } )//CAMPO//DESCRICAO //"Filial do Sistema."
	aAdd( aHelp , { "TG5_CODPER" , STR0199 } )//CAMPO//DESCRICAO //"Código de identificação do perigo."
	aAdd( aHelp , { "TG5_CODAVA" , STR0207 } )//CAMPO//DESCRICAO //"Código de identificação da avaliação."
	aAdd( aHelp , { "TG5_CODOPC" , STR0225 } )//CAMPO//DESCRICAO //"Codigo de identificação da opção."
	aAdd( aHelp , { "TG5_DTRESU" , STR0226 } )//CAMPO//DESCRICAO //"Data do resultado da avaliação."
	aAdd( aHelp , { "TG5_PESO"   , STR0227 } )//CAMPO//DESCRICAO //"Peso."
	aAdd( aHelp , { "TG5_RESULT" , STR0228 } )//CAMPO//DESCRICAO //"Resultado da Avaliação."
	
	//Analise de Risco TG6 - TAB
	aAdd( aHelp , { "TG6_FILIAL" , STR0195 } )//CAMPO//DESCRICAO //"Filial do Sistema."
	aAdd( aHelp , { "TG6_ORDEM"  , STR0229 } )//CAMPO//DESCRICAO //"Numero da Ordem."
	aAdd( aHelp , { "TG6_CODPER" , STR0230 } )//CAMPO//DESCRICAO //"Codigo de identificação do perigo."
	aAdd( aHelp , { "TG6_NOMPER" , STR0231 } )//CAMPO//DESCRICAO //"Nome do perigo."
	aAdd( aHelp , { "TG6_CODDAN" , STR0232 } )//CAMPO//DESCRICAO //"Codigo de identificação do dano."
	aAdd( aHelp , { "TG6_NOMDAN" , STR0233 } )//CAMPO//DESCRICAO //"Nome do dano."
	aAdd( aHelp , { "TG6_CODCLA" , STR0234 } )//CAMPO//DESCRICAO //"Codigo de identificação da Classe."
	aAdd( aHelp , { "TG6_NOMCLA" , STR0235 } )//CAMPO//DESCRICAO //"Nome da Classe."
	aAdd( aHelp , { "TG6_CODEST" , STR0239 } )//CAMPO//DESCRICAO //"Codigo de identificação da estrutura."
	aAdd( aHelp , { "TG6_CODNIV" , STR0240 } )//CAMPO//DESCRICAO //"Codigo de identificação do nível."
	aAdd( aHelp , { "TG6_DESNIV" , STR0241 } )//CAMPO//DESCRICAO //"Descrição da identificação do nível."
	aAdd( aHelp , { "TG6_DTRESU" , STR0242 } )//CAMPO//DESCRICAO //"Data do resultado."
	aAdd( aHelp , { "TG6_DESCRI" , STR0243 } )//CAMPO//DESCRICAO //"Informe as observações da avaliação."
	aAdd( aHelp , { "TG6_DTFINA" , STR0244 } )//CAMPO//DESCRICAO //"Data final da avaliação."
	aAdd( aHelp , { "TG6_SITUAC" , STR0250 } )//CAMPO//DESCRICAO //"Indica qual a situacao do desempenho.1=Aberto;2=Fechado;3=Fechado S/ Plano Ação;4=Fechado S/ Plano Emer.;5=Fechado S/ Planos"
	aAdd( aHelp , { "TG6_NUMRIS" , STR0253 } )//CAMPO//DESCRICAO //"Identifica o número do risco gerado."
	aAdd( aHelp , { "TG6_REVISA" , STR1256 } )//CAMPO//DESCRICAO //"Identifica o número do risco gerado."
	
	//Avaliação x Perigo TG7 - TAD
	aAdd( aHelp , { "TG7_FILIAL" , STR0195 } )//CAMPO//DESCRICAO //"Filial do Sistema."
	aAdd( aHelp , { "TG7_CODAVA" , STR0254 } )//CAMPO//DESCRICAO //"Codigo de identificação da avaliação."
	aAdd( aHelp , { "TG7_NOMAVA" , STR0255 } )//CAMPO//DESCRICAO //"Nome da avaliação."
	aAdd( aHelp , { "TG7_CODOPC" , STR0256 } )//CAMPO//DESCRICAO //"Codigo da opçãao"
	aAdd( aHelp , { "TG7_PESO"   , STR0257 } )//CAMPO//DESCRICAO //"Informe o percentual de peso."
	aAdd( aHelp , { "TG7_INDICA" , STR0258 } )//CAMPO//DESCRICAO //"Indicação da avaliação."
	aAdd( aHelp , { "TG7_ORDEM"  , STR0229 } )//CAMPO//DESCRICAO //"Numero da ordem."
	
	//Dano TG8 - TAE
	aAdd( aHelp , { "TG8_FILIAL" , STR0195 } )//CAMPO//DESCRICAO //"Filial do Sistema."
	aAdd( aHelp , { "TG8_CODDAN" , STR0259 } )//CAMPO//DESCRICAO //"Código do dano."
	aAdd( aHelp , { "TG8_DESCRI" , STR0260 } )//CAMPO//DESCRICAO //"Descrição do dano."
	aAdd( aHelp , { "TG8_OBSERV" , STR0206 } )//CAMPO//DESCRICAO //"Observações Gerais."
    
	//Perigo x Area TG9 - TAG
	aAdd( aHelp , { "TG9_FILIAL" , STR0195 } )//CAMPO//DESCRICAO //"Filial do Sistema."
	aAdd( aHelp , { "TG9_CODPER" , STR0230 } )//CAMPO//DESCRICAO //"Codigo de identificação do Perigo."
	aAdd( aHelp , { "TG9_CODEST" , STR0239 } )//CAMPO//DESCRICAO //"Codigo de identificação da estrutura."
	aAdd( aHelp , { "TG9_CODNIV" , STR0240 } )//CAMPO//DESCRICAO //"Codigo de identificação do nível."
	aAdd( aHelp , { "TG9_NIVSUP" , STR0261 } )//CAMPO//DESCRICAO //"Nível Superior."
	
	//Dano x Requisito TGA - TAI
	aAdd( aHelp , { "TGA_FILIAL" , STR0195 } )//CAMPO//DESCRICAO //"Filial do sistema."
	aAdd( aHelp , { "TGA_CODDAN" , STR0262 } )//CAMPO//DESCRICAO //"Código do dano ao qual esta relacionado a legislação."
	aAdd( aHelp , { "TGA_CODLEG" , STR0263 } )//CAMPO//DESCRICAO //"Código do Requisito."
	aAdd( aHelp , { "TGA_EMENTA" , STR0264 } )//CAMPO//DESCRICAO //"Ementa da legislação."
	
	//Perigo x Requisito TGB - TAJ
	aAdd( aHelp , { "TGB_FILIAL" , STR0195 } )//CAMPO//DESCRICAO //"Filial do Sistema."
	aAdd( aHelp , { "TGB_CODPER" , STR0230 } )//CAMPO//DESCRICAO //"Codigo de identificação do perigo."
	aAdd( aHelp , { "TGB_CODLEG" , STR0265 } )//CAMPO//DESCRICAO //"Codigo do Requisito legal para o sistema"
	aAdd( aHelp , { "TGB_EMENTA" , STR0266 } )//CAMPO//DESCRICAO //"Descrição suscinta da Lei ou demanda para possibilitar a identificação da mesma."
	
	//Pessoas Expostas ao Dano TGC - TAN
	aAdd( aHelp , { "TGC_FILIAL" , STR0195 } )//CAMPO//DESCRICAO //"Filial do Sistema."
	aAdd( aHelp , { "TGC_ORDEM"  , STR0267 } )//CAMPO//DESCRICAO //"Informar o código da Ordem"
	aAdd( aHelp , { "TGC_CODFUN" , STR0268 } )//CAMPO//DESCRICAO //"Código da Função."
	aAdd( aHelp , { "TGC_MAT"    , STR0269 } )//CAMPO//DESCRICAO //"Matrícula do Funcionário."
	
	//Histórico de Avaliações TGD - TAO
	aAdd( aHelp , { "TGD_FILIAL" , STR0195 } )//CAMPO//DESCRICAO //"Filial do Sistema."
	aAdd( aHelp , { "TGD_ORDEM"  , STR0229 } )//CAMPO//DESCRICAO //"Numero da Ordem."
	aAdd( aHelp , { "TGD_CODPER" , STR0230 } )//CAMPO//DESCRICAO //"Codigo de identificação do perigo."
	aAdd( aHelp , { "TGD_NOMPER" , STR0231 } )//CAMPO//DESCRICAO //"Nome do perigo."
	aAdd( aHelp , { "TGD_CODDAN" , STR0232 } )//CAMPO//DESCRICAO //"Codigo de identificação do dano."
	aAdd( aHelp , { "TGD_NOMDAN" , STR0233 } )//CAMPO//DESCRICAO //"Nome do dano."
	aAdd( aHelp , { "TGD_CODCLA" , STR0234 } )//CAMPO//DESCRICAO //"Codigo de identificação da Classe."
	aAdd( aHelp , { "TGD_NOMCLA" , STR0235 } )//CAMPO//DESCRICAO //"Nome da Classe."
	aAdd( aHelp , { "TGD_CODEST" , STR0239 } )//CAMPO//DESCRICAO //"Codigo de identificação da estrutura."
	aAdd( aHelp , { "TGD_CODNIV" , STR0240 } )//CAMPO//DESCRICAO //"Codigo de identificação do nível."
	aAdd( aHelp , { "TGD_DESNIV" , STR0241 } )//CAMPO//DESCRICAO //"Descrição da identificação do nível."
	aAdd( aHelp , { "TGD_DTRESU" , STR0242 } )//CAMPO//DESCRICAO //"Data do resultado."
	aAdd( aHelp , { "TGD_DESCRI" , STR0243 } )//CAMPO//DESCRICAO //"Informe as observações da avaliação."
	aAdd( aHelp , { "TGD_DTFINA" , STR0244 } )//CAMPO//DESCRICAO //"Data final da avaliação."
	aAdd( aHelp , { "TGD_SITUAC" , STR0250 } )//CAMPO//DESCRICAO //"Indica qual a situacao do desempenho.1=Aberto;2=Fechado;3=Fechado S/ Plano Ação;4=Fechado S/ Plano Emer.;5=Fechado S/ Planos"
	aAdd( aHelp , { "TGD_CODOBJ" , STR0271 } )//CAMPO//DESCRICAO //"Código do Objetivo"
	aAdd( aHelp , { "TGD_NOMOBJ" , STR0159 } )//CAMPO//DESCRICAO //"Descrição do Objetivo"
	aAdd( aHelp , { "TGD_ORDEM"  , STR0272 } )//CAMPO//DESCRICAO //"Ordem da Avaliação."
	aAdd( aHelp , { "TGD_NUMRIS" , STR0253 } )//CAMPO//DESCRICAO //"Identifica o número do risco gerado."
	aAdd( aHelp , { "TGD_REAVAL" , STR1239 } )//CAMPO//DESCRICAO //“Indica se a classe precisará de reavaliação do Perigo x Dano caso seja atingida.”
	
	//Histórico Critérios Avaliação TGE - TAP
	aAdd( aHelp , { "TGE_FILIAL" , STR0195                    } )//CAMPO//DESCRICAO //"Filial do Sistema."
	aAdd( aHelp , { "TGE_CODHIS" , STR0273                  } )//CAMPO//DESCRICAO //"Codigo do historico."
	aAdd( aHelp , { "TGE_ORDEM"  , STR0272                   } )//CAMPO//DESCRICAO //"Ordem da avaliação."
	aAdd( aHelp , { "TGE_CODAVA" , STR0254 } )//CAMPO//DESCRICAO //"Codigo de identificação da avaliação."
	aAdd( aHelp , { "TGE_CODOPC" , STR0225     } )//CAMPO//DESCRICAO //"Codigo de identificação da opção."
	aAdd( aHelp , { "TGE_INDICA" , STR0274     } )//CAMPO//DESCRICAO //"Informa a indicação da avaliação."
	aAdd( aHelp , { "TGE_PESO"   , STR0275         } )//CAMPO//DESCRICAO //"Informe o peso em percentual."
	
	//Planos de Ação da Análise TGF
	aAdd( aHelp , { "TGF_FILIAL" , STR0195						} )//CAMPO//DESCRICAO //"Filial do Sistema."
	aAdd( aHelp , { "TGF_ANALIS" , STR0276			} )//CAMPO//DESCRICAO //"Código da Análise Preliminar."
	aAdd( aHelp , { "TGF_CODPLA" , STR0277				} )//CAMPO//DESCRICAO //"Código do Plano de AÇão."
	aAdd( aHelp , { "TGF_DESCRI" , STR0278 			} )//CAMPO//DESCRICAO //"Descrição do Plano de Ação."
	aAdd( aHelp , { "TGF_DTIMPL" , STR0279	} )//CAMPO//DESCRICAO //"Data de Implantação do Plano de AÇão."
	aAdd( aHelp , { "TGF_PRIORI" , STR1244 + STR1229	} )//CAMPO//DESCRICAO //"Indica priorização por: ""1=Eliminação;2=Substituição;3=Controle de Engenharia;4=Sinalização Alerta;5=Controles Administrativos;6=EPI"
	
	//Planos Emergenciais TGG
	aAdd( aHelp , { "TGG_FILIAL" , STR0195							} )//CAMPO//DESCRICAO //"Filial do Sistema."
	aAdd( aHelp , { "TGG_ANALIS" , STR0276 				} )//CAMPO//DESCRICAO //"Código da Análise Preliminar."
	aAdd( aHelp , { "TGG_CODPLA" , STR0280				} )//CAMPO//DESCRICAO //"Código do Plano Emergencial."
	aAdd( aHelp , { "TGG_DESCRI" , STR0281			} )//CAMPO//DESCRICAO //"Descrição do Plano Emergencial."
	aAdd( aHelp , { "TGG_RESPON" , STR0282	} )//CAMPO//DESCRICAO //"Nome do Responsável do Plano Emergencial."
	
	//Objetivos da Análise TGH
	aAdd( aHelp , { "TGH_FILIAL" , STR0195				} )//CAMPO//DESCRICAO //"Filial do Sistema."
	aAdd( aHelp , { "TGH_ANALIS" , STR0276 	} )//CAMPO//DESCRICAO //"Código da Análise Preliminar."
	aAdd( aHelp , { "TGH_CODOBJ" , STR0283			} )//CAMPO//DESCRICAO //"Código do Objetivo."
	aAdd( aHelp , { "TGH_DESCRI" , STR0252			} )//CAMPO//DESCRICAO //"Descrição do Objetivo."
	
	//Monitoramentos da Análise TGI
	aAdd( aHelp , { "TGI_FILIAL" , STR0195				} )//CAMPO//DESCRICAO //"Filial do Sistema."
	aAdd( aHelp , { "TGI_ANALIS" , STR0276 	} )//CAMPO//DESCRICAO //"Código da Análise Preliminar."
	aAdd( aHelp , { "TGI_CODMON" , STR0284		} )//CAMPO//DESCRICAO //"Código do Monitoramento."
	aAdd( aHelp , { "TGI_DESCRI" , STR0285	} )//CAMPO//DESCRICAO //"Descrição do Monitoramento."
	aAdd( aHelp , { "TGI_PRIORI" , STR1244	+STR1229} )//CAMPO//DESCRICAO //"Indica priorização por:"1=Eliminação;2=Substituição;3=Controle de Engenharia;4=Sinalização Alerta;5=Controles Administrativos;6=EPI"
    
	//Historicos
	//Planos de Ação da Análise TGJ
	aAdd( aHelp , { "TGJ_FILIAL" , STR0195						} )//CAMPO//DESCRICAO //"Filial do Sistema."
	aAdd( aHelp , { "TGJ_CODHIS" , STR0286					} )//CAMPO//DESCRICAO //"Código do Histórico."
	aAdd( aHelp , { "TGJ_ANALIS" , STR0276			} )//CAMPO//DESCRICAO //"Código da Análise Preliminar."
	aAdd( aHelp , { "TGJ_CODPLA" , STR0277				} )//CAMPO//DESCRICAO //"Código do Plano de AÇão."
	aAdd( aHelp , { "TGJ_DESCRI" , STR0278 			} )//CAMPO//DESCRICAO //"Descrição do Plano de Ação."
	aAdd( aHelp , { "TGJ_DTIMPL" , STR0279	} )//CAMPO//DESCRICAO //"Data de Implantação do Plano de AÇão."
	aAdd( aHelp , { "TGJ_PRIORI" , STR1244	+STR1229} )//CAMPO//DESCRICAO //"Indica priorização por:"1=Eliminação;2=Substituição;3=Controle de Engenharia;4=Sinalização Alerta;5=Controles Administrativos;6=EPI"
   
	//Planos Emergenciais TGK
	aAdd( aHelp , { "TGK_FILIAL" , STR0195							} )//CAMPO//DESCRICAO //"Filial do Sistema."
	aAdd( aHelp , { "TGK_CODHIS" , STR0286			 			} )//CAMPO//DESCRICAO //"Código do Histórico."
	aAdd( aHelp , { "TGK_ANALIS" , STR0276 				} )//CAMPO//DESCRICAO //"Código da Análise Preliminar."
	aAdd( aHelp , { "TGK_CODPLA" , STR0280				} )//CAMPO//DESCRICAO //"Código do Plano Emergencial."
	aAdd( aHelp , { "TGK_DESCRI" , STR0281			} )//CAMPO//DESCRICAO //"Descrição do Plano Emergencial."
	aAdd( aHelp , { "TGK_RESPON" , STR0282	} )//CAMPO//DESCRICAO //"Nome do Responsável do Plano Emergencial."
	
	//Objetivos da Análise TGL
	aAdd( aHelp , { "TGL_FILIAL" , STR0195				} )//CAMPO//DESCRICAO //"Filial do Sistema."
	aAdd( aHelp , { "TGL_CODHIS" , STR0286			} )//CAMPO//DESCRICAO //"Código do Histórico."
	aAdd( aHelp , { "TGL_ANALIS" , STR0276 	} )//CAMPO//DESCRICAO //"Código da Análise Preliminar."
	aAdd( aHelp , { "TGL_CODOBJ" , STR0283			} )//CAMPO//DESCRICAO //"Código do Objetivo."
	aAdd( aHelp , { "TGL_DESCRI" , STR0252			} )//CAMPO//DESCRICAO //"Descrição do Objetivo."
	
	//Monitoramentos da Análise TGM
	aAdd( aHelp , { "TGM_FILIAL" , STR0195				} )//CAMPO//DESCRICAO //"Filial do Sistema."
	aAdd( aHelp , { "TGM_CODHIS" , STR0286			} )//CAMPO//DESCRICAO //"Código do Histórico."
	aAdd( aHelp , { "TGM_ANALIS" , STR0276 	} )//CAMPO//DESCRICAO //"Código da Análise Preliminar."
	aAdd( aHelp , { "TGM_CODMON" , STR0284		} )//CAMPO//DESCRICAO //"Código do Monitoramento."
	aAdd( aHelp , { "TGM_DESCRI" , STR0285	} )//CAMPO//DESCRICAO	 //"Descrição do Monitoramento."
	aAdd( aHelp , { "TGM_PRIORI" , STR1244 + STR1229	} )//CAMPO//DESCRICAO //"Indica priorização por: ""1=Eliminação;2=Substituição;3=Controle de Engenharia;4=Sinalização Alerta;5=Controles Administrativos;6=EPI"
	
	//Fórmulas da Análise TGN
	aAdd( aHelp , { "TGN_FILIAL" , STR0195				} )//CAMPO//DESCRICAO //"Filial do Sistema."
	aAdd( aHelp , { "TGN_ANALIS" , STR0276 	} )//CAMPO//DESCRICAO //"Código da Análise Preliminar."
	aAdd( aHelp , { "TGN_CODFOR" , STR0236 } )//CAMPO//DESCRICAO //"Codigo de identificação da Formula."
	aAdd( aHelp , { "TGN_RESULT" , STR0228 } )//CAMPO//DESCRICAO //"Resultado da avaliação."
	
	//Histórico Fórmulas da Análise TGO
	aAdd( aHelp , { "TGO_FILIAL" , STR0195				} )//CAMPO//DESCRICAO //"Filial do Sistema."
	aAdd( aHelp , { "TGO_CODHIS" , STR0286			} )//CAMPO//DESCRICAO //"Código do Histórico."
	aAdd( aHelp , { "TGO_ANALIS" , STR0276 	} )//CAMPO//DESCRICAO //"Código da Análise Preliminar."
	aAdd( aHelp , { "TGO_CODFOR" , STR0236 } )//CAMPO//DESCRICAO //"Codigo de identificação da Formula."
	aAdd( aHelp , { "TGO_RESULT" , STR0228 } )//CAMPO//DESCRICAO //"Resultado da avaliação."
	
	//Revisão
	aAdd( aHelp , { "TGP_FILIAL" , STR0195				} )//CAMPO//DESCRICAO //"Filial do Sistema."
	aAdd( aHelp , { "TGP_REVISA" , STR1260				} )//CAMPO//DESCRICAO //"Código da Revisão"
	aAdd( aHelp , { "TGP_DESCRI" , STR1261				} )//CAMPO//DESCRICAO //"Descrição da Revisão"
	
	//Dano x Ocorrência
	aAdd( aHelp , { "TCY_FILIAL" , STR0195				} )//CAMPO//DESCRICAO //"Filial do Sistema."
	aAdd( aHelp , { "TCY_CODOCO" , STR0171				} )//CAMPO//DESCRICAO //"Ocorrência"
	aAdd( aHelp , { "TCY_CODDAN" , STR0259				} )//CAMPO//DESCRICAO //"Código do dano."
	aAdd( aHelp , { "TCY_DESCRI" , STR0260				} )//CAMPO//DESCRICAO //"Descrição do dano."
	
	//TAU - Política
	aAdd( aHelp , { "TAU_FLAG"   , STR0287 } )//CAMPO//DESCRICAO //"Indicativo se o registro é utilizado pelo módulo de Medicina e Segurança do Trabalho, Gestão Ambiental ou ambos."
	aAdd( aHelp , { "TAU_TIPO"   , "Indica o tipo de política a ser utilizada:" + CRLF + STR1231 } )//CAMPO//DESCRICAO //"Indicativo se o registro é utilizado pelo módulo de Medicina e Segurança do Trabalho, Gestão Ambiental ou ambos."
	
	//TBH - Objetivos
	aAdd( aHelp , { "TBH_FLAG"   , STR0287 } )//CAMPO//DESCRICAO //"Indicativo se o registro é utilizado pelo módulo de Medicina e Segurança do Trabalho, Gestão Ambiental ou ambos."
	
	//TCD - Monitoramento
	aAdd( aHelp , { "TCD_FLAG"   , STR0287 } )//CAMPO//DESCRICAO //"Indicativo se o registro é utilizado pelo módulo de Medicina e Segurança do Trabalho, Gestão Ambiental ou ambos."
	aAdd( aHelp , { "TCD_CODPER" , STR0288 } )//CAMPO//DESCRICAO //"Código do perigo vinculado ao monitoramento."
	aAdd( aHelp , { "TCD_NOMPER" , STR0289 } )//CAMPO//DESCRICAO //"Nome do perigo vinculado ao monitoramento."
	aAdd( aHelp , { "TCD_CODDAN" , STR0290 } )//CAMPO//DESCRICAO //"Código do dano vinculado ao monitoramento."
	aAdd( aHelp , { "TCD_DESDAN" , STR0291 } )//CAMPO//DESCRICAO //"Descrição do dano vinculado ao monitoramento."
	aAdd( aHelp , { "TCD_TIPO" 	, STR1240 + STR1231 })//CAMPO//DESCRICAO //"Indica o tipo do monitoramento: 1=Ambiental;2=QSMS;3=SMS;4=SSO."
	
	
	//TCO - Oportunidade de Melhoria
	aAdd( aHelp , { "TCO_FLAG"   , STR0287 } )//CAMPO//DESCRICAO //"Indicativo se o registro é utilizado pelo módulo de Medicina e Segurança do Trabalho, Gestão Ambiental ou ambos."
	aAdd( aHelp , { "TCO_CODDAN" , STR0292 } )//CAMPO//DESCRICAO //"Código do dano vinculado a oportunidade de melhoria."
	aAdd( aHelp , { "TCO_DESDAN" , STR0293 } )//CAMPO//DESCRICAO //"Descrição do dano vinculado a oportunidade de melhoria."
	aAdd( aHelp , { "TCO_CODFUN" , STR0294 } )//CAMPO//DESCRICAO //"Código do funcionário autor da oportunidade de melhoria."
	aAdd( aHelp , { "TCO_NOMFUN" , STR0295 } )//CAMPO//DESCRICAO //"Nome do funcionário autor da oportunidade de melhoria."
	
	//TNC - Acidentes
	aAdd( aHelp , { "TNC_ANALIS" , STR0296 } )//CAMPO//DESCRICAO //"C´digo da Análise Preliminar vinculada ao acidente."
	aAdd( aHelp , { "TNC_OCOPLA" , STR0297 } )//CAMPO//DESCRICAO //"C´digo da Ocorrência vinculada ao acidente."
    
    //TCH - Medicoes executadas
    aAdd( aHelp , { "TCH_CODPLA" , STR0298 } )//CAMPO//DESCRICAO //"Indica o codigo do plano de ação vinculado ao monitoramento executado."
    aAdd( aHelp , { "TCH_DESPLA" , STR0354 } )//CAMPO//DESCRICAO //"Descrição do plano de ação vinculado ao monitoramento executado."
    
	//TCG - Responsáveis pelo monitoramento
	aAdd( aHelp , { "TCG_TIPRES" , STR0299 } )//CAMPO//DESCRICAO //"Indica o tipo de responsável. 1 - Usuário ; 2 - Funcionário."
	
	//TNI - Plano de Ação 
	aAdd( aHelp , { "TNI_DETALH" , STR0355 } )//CAMPO//DESCRICAO //"Descrição detalhada das ações a serem tomadas."
	aAdd( aHelp , { "TNI_MMSYP1" , STR0355 } )//CAMPO//DESCRICAO //"Descrição detalhada das ações a serem tomadas."
	
	//TBB - Plano Emergencial
	aAdd( aHelp , { "TBB_INDAVA" , STR1236 } )//CAMPO//DESCRICAO //"Indica se o plano emergencial está na primeira avaliação, se foi reavaliado ou se necessita ser reavaliado. As opções são: 1=Primeira;2=Necessita Reavaliação;3=Reavaliado."
	
	//---------------------
	// Utilizacao de HELP
	//---------------------
	
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fTratMode
Realiza os tratamentos dos Modos
Uso UPDMDT70

@return Nil

@sample
fTratMode( @aModos )

@author Jackson Machado
@since 20/03/2013
/*/
//---------------------------------------------------------------------
Static Function fTratMode( aModos )
    
	Local nX		:= 0
	Local nMod 		:= 0
	Local cTabela	:= ""
	Local aArrMod	:= {}
	
	For nMod := 1 To Len( aModos )
		cTabela := aModos[ nMod , 1 ]
		aArrMod := aClone( aModos[ nMod , 2 ] )
		For nX := 1 To 3
			aArrMod[ nX ] := FwModeAccess( cTabela , nX )
		Next nX
		aModos[ nMod , 2 ] := aClone( aArrMod )
	Next nMod
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fFinal
Define as mudancas a serem realizadas apos o termino do update.
Uso UPDMDT70

@return Nil

@sample
fFinal()

@author Jackson Machado
@since 20/03/2013
/*/
//---------------------------------------------------------------------
Static Function fFinal()

	Local nTabelas := 0//Contador de For
	Local cTabela  := ""//Salva tabela para utilizacao
	Local aTabelas := { "TAU" , "TCD" , "TCO" , "TBH" }//Array de tabelas inicializadoras

	                                                                                                   
	For nTabelas := 1 To Len( aTabelas )//Percorre todas as tabelas
		cTabela := aTabelas[ nTabelas ]//Salva tabela para utilizacao
		dbSelectArea( cTabela )//Posiciona no primeiro registro da tabela
		dbGoTop()
		While ( cTabela )->( !Eof() ) //Percorre toda a tabela para alterar o campo de FLAG, inicializando com '1' (SGA)
			If Empty( &( cTabela+"->"+ PrefixoCPO( cTabela ) + "_FLAG"  ) )
				RecLock( cTabela , .F. )
				&( cTabela + "->" + PrefixoCPO( cTabela ) + "_FLAG" ) := "1"
				( cTabela )->( MsUnLock() )
			EndIf
			( cTabela )->( dbSkip() )
		End		
	Next nTabelas
    
    //Verifica a tabela de Planos Emergenciais
	dbSelectArea( "TBB" )
	dbSetOrder( 1 )
	dbGoTop()
	While TBB->( !Eof() )
		If Empty( TBB->TBB_INDAVA )
			RecLock( "TBB" , .F. )
			TBB->TBB_INDAVA := "1"
			TBB->( MsUnLock() )
		EndIf
		TBB->( dbSkip() )
	End
	
	//Verifica a tabela de responsaveis do monitorament
	dbSelectArea( "TCG" )
	dbSetOrder( 1 )
	dbGoTop()
	While TCG->( !Eof() )
		If Empty( TCG->TCG_TIPRES )
			RecLock( "TCG" , .F. )
			TCG->TCG_TIPRES := "1"
			TCG->( MsUnLock() )
		EndIf
		TCG->( dbSkip() )
	End
	
	//Verifica as tabelas de CheckList
	dbSelectArea( "TBG" )
	dbSetOrder( 1 )
	dbGoTop()
	While TBG->( !Eof() )
		If Empty( TBG->TBG_TIPQUE )
			RecLock( "TBG" , .F. )
			TBG->TBG_TIPQUE := "1"
		EndIf
		TBG->( dbSkip() )
	End
	dbSelectArea( "TBQ" )
	dbSetOrder( 1 )
	dbGoTop()
	While TBQ->( !Eof() )
		If Empty( TBQ->TBQ_TIPQUE )
			RecLock( "TBQ" , .F. )
			TBQ->TBQ_TIPQUE := "1"
		EndIf
		TBQ->( dbSkip() )
	End
	//Todos os registros de avaliação
	dbSelectArea("TG7")                         
	TG7->( dbGotop() )
	While TG7->( !Eof() )
		If Empty( TG7->TG7_OK )
			RecLock("TG7",.F.)
			TG7->TG7_OK := "1"
			TG7->( MsUnLock() )
		EndIf
		TG7->( dbSkip() )
	End
	
	dbSelectArea("TG6")
	TG6->( dbGoTop() )
	While TG6->( !Eof() )
		dbSelectArea("TG3")
		TG3->( dbGoTop() )
		While TG3->( !Eof() )
			dbSelectArea("TG7")
			dbSetOrder(1)
			If !dbSeek( xFilial("TG7") + TG6->TG6_ORDEM + TG3->TG3_CODAVA + TG3->TG3_CODOPC )
				RecLock("TG7",.T.)
				TG7->TG7_FILIAL := xFilial("TG7")
				TG7->TG7_ORDEM  := TG6->TG6_ORDEM
				TG7->TG7_CODAVA := TG3->TG3_CODAVA
				TG7->TG7_CODOPC := TG3->TG3_CODOPC
				TG7->TG7_INDICA := NGSEEK( "TG2", TG3->TG3_CODAVA, 1, "TG2_TIPO" )
				TG7->TG7_OK	  := "2"
				TG7->( MsUnLock() )
			EndIf
			TG3->( dbSkip() )	
		End
		TG6->( dbSkip() )
	End
	
	NGSX3ORDER( "TCG_TIPRES" , "TCG" , "TCG_CODMON" )
	NGSX3ORDER( "TBG_CODCHK" , "TBG" , "TBG_TIPQUE" )
	
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fVerEmp
Verifica a necessidade de aplicacao de outros UPDATES
Uso UPDMDT70

@return Nil

@sample
fVerEmp()

@author Jackson Machado
@since 20/03/2013
/*/
//---------------------------------------------------------------------
Static Function fVerEmp()
	 
	If !NGCADICBASE( "TBB_MODULO" , "A" , "TBB" , .F. )
		NGUpdObserv( STR0300 + " UPDMDT62" + CRLF + ; // "Para utilizar este processo é necessário executar a função "
							STR0301 + " XXXXXX." , .F. )// "Para maiores informações consulte o Boletim Técnico de número: "###"NÃO CONFORMIDADE"
		Return .F.
	EndIf
	If !AliasInDic( "TJ1" )
		NGUpdObserv( STR0300 + " UPDMDT88" + CRLF + ; // "Para utilizar este processo é necessário executar a função "
						 	STR0301 + " XXXXXX." , .F. )// "Para maiores informações consulte o Boletim Técnico de número: "###"NÃO CONFORMIDADE"
		Return .F.
	EndIf
	
Return .T.