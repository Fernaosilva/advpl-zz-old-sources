#Include "Average.ch"  
#Include "Fileio.ch" 

#define FO_READWRITE  2 
#define FO_EXCLUSIVE 16    // Exclusive use (other processes have no access)
#define BLOCK_READ 1024
#define TAB CHR(9)+CHR(9)+CHR(9)+CHR(9)
#define TA2 CHR(9)+CHR(9)+CHR(9) 
#define TA1 CHR(9)+CHR(9)

/*
Funcao      : UEFIERGS
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação dos campos necessários para integração com o portal FIERGS
Autor       : Laercio G Souza Jr
Data/Hora   : 27/08/2015 - 09:15
*/
*------------------------*
User Function UEFIERGS(o)
*------------------------*
	If FindFunction("AVUpdate01")
	   oUpd           := AVUpdate01():New()
	   oUpd:aChamados := { {EEC, {|o| UEFIERGS(o) }} }
	   oUpd:cTitulo := "Integração FIERGS"
	   oUpd:cDescricao := "Esta rotina fará a atualização do ambiente para possibilitar a geração do XML do certificado de origem para integração no portal da FIERGS."
	   oUpd:Init(o)
	Else
	   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
	EndIf
Return .T.

*--------------------------*
Static Function UEFIERGS(o)
*--------------------------*
   
   UE_CERT_ORI()  // Inclusão Certificado Origem Fiergs - "F-001"
   AtuMenuFIESP() // Atualizar menu do SIGAEEC   
   
   o:TableData('MENU'   ,{'SIGAEEC','EECEI100'    ,{"Atualizações","Int.Cert.Origem"},'EECEI100'   ,{'Fiesp'       ,'Fiesp'       ,'Fiesp'             },'1',{'EEP','EER'}																,'xxxxxxxxxx','0'})
   o:TableData('MENU'   ,{'SIGAEEC','EI100Fiergs' ,{"Atualizações","Int.Cert.Origem"},'EI100Fiergs',{'Fiergs'      ,'Fiergs'      ,'Fiergs'            },'1',{'EEP','EER'}																,'xxxxxxxxxx','0'})
   o:TableData('MENU'   ,{'SIGAEEC','EICTE110'    ,{"&Miscelanea"}                   ,'EICTE110'   ,{'Tabela de/Para','Tabela de/Para','Tabela de/Para'},'1',{'SJ0','SJ5','SJ6','SYL','SYM','SYN','SYO','SYU','SYV','SYX','SYZ'},'xxxxxxxxxx','0'})
	  
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"      ,"X6_TIPO","X6_DESCRIC"                               ,"X6_DSCSPA"                                ,"X6_DSCENG"                               ,"X6_DESC1"                                  ,"X6_DSCSPA1"                              ,"X6_DSCENG1"                                  ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI","X6_PYME"})
   o:TableData(  "SX6",{"  "       ,"MV_EEC0047"  ,"C"      ,"Codigo empresa FIERGS para integração    ",                                           ,""                                        ,"do certificado de origem.                 ",""                                        ,""                                            ,""        ,""          ,""          ," "          ," "          ," "          ,"S"        ,"S"      })
    
   o:TableStruct("SIX",{ "INDICE","ORDEM" ,"CHAVE"                                          , "DESCRICAO"                                         ,"DESCSPA"                                           ,"DESCENG"                                           ,"PROPRI","F3" ,"NICKNAME" ,"SHOWPESQ"})
   o:TableData(  "SIX",{ "SY0"   , '6'    ,"Y0_FILIAL+Y0_PROCESS+Y0_ROTINA"                 , "Filial + Proceso + Rotina"                         ,"Filial + Proceso + Rotina"                         ,"Filial + Proceso + Rotina"                         ,'S'     , ''  ,''         ,'S'       })
   o:TableData(  "SIX",{ "SYU"   , '3'    ,"YU_FILIAL+YU_DESP+YU_TIP_CAD+YU_ORIGEM"         , "Despachante + Tipo Cadast. + Origem"               ,"Despachante + Tipo Cadast. + Origem"               ,"Despachante + Tipo Cadast. + Origem"               ,'S'     , ''  ,''         ,'S'       })
   o:TableData(  "SIX",{ "SYU"   , '4'    ,"YU_FILIAL+YU_DESP+YU_TIP_CAD+YU_EASY+YU_ORIGEM" , "Despachante + Tipo Cadast. + Codigo Easy + Origem" ,"Despachante + Tipo Cadast. + Codigo Easy + Origem" ,"Despachante + Tipo Cadast. + Codigo Easy + Origem" ,'S'     , ''  ,''         ,'S'       })
   o:TableData(  "SIX",{ "E09"   , '1'    ,"E09_FILIAL+E09_STATUS+E09_TIPO+E09_PREEMB"      , "Status + Tipo + Prep.Embarq."                      ,"Estatus + Tipo + Prep.Embarq."                     ,"Estatus + Tipo + Prep.Embarq."                     ,'S'     , ''  ,''         ,'S'       })
   o:TableData(  'SIX',{ 'EEB'   , '2'    ,'EEB_FILIAL + EEB_PEDIDO + EEB_OCORRE + EEB_FORNEC + EEB_LOJAF + EEB_TIPOAG + EEB_TIPCOM','Filial + Pedido + Ocorrencia + Fornecedor + Loja + Tipo Agente + Tipo Comissao','Filial + Pedido + Ocorrencia + Fornecedor + Loja + Tipo Agente + Tipo Comissao','Filial + Pedido + Ocorrencia + Fornecedor + Loja + Tipo Agente + Tipo Comissao',,,,'S'})
   
   o:TableStruct("SX3",{"X3_ARQUIVO"  ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"   ,"X3_TITSPA"  ,"X3_TITENG"    ,"X3_DESCRIC"            ,"X3_DESCSPA"              ,"X3_DESCENG"          ,"X3_PICTURE"            ,"X3_VALID"  ,"X3_USADO"   ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"      ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData( "SX3", {"SY0"         ,"15"       ,"Y0_ROTINA"  ,"C"       ,20           ,0            ,"Rotina"      ,"Rotina"     ,"Rotina"       ,"Rotina"                ,"Rotina"                  ,"Rotina"              , ""                     ,""          ,NAO_USADO    ,""               ,""      ,1          ,""              ,""         ,""           ,""          ,"N"         ,"V"         ,"R"         ,""           ,""          ,""             ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,           ,            ,           ,         })
   o:TableData( "SX3", {"SYU"         ,"15"       ,"YU_ORIGEM"  ,"C"       ,3            ,0            ,"Origem"      ,"Origem"     ,"Origem"       ,"Origem"                ,"Origem"                  ,"Origem"              , ""                     ,""          ,NAO_USADO    ,""               ,""      ,           ,""              ,""         ,""           ,""          ,"N"         ,"V"         ,"R"         ,""           ,""          ,""             ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,           ,            ,           ,         })    
   o:TableData( "SX3", {"E09"         ,"13"       ,"E09_INFJUS" ,"C"       ,6            ,0            ,"Just.Fatura" ,"Just.Fatura","Just.Fatura"  ,"Justificativa Fatura"  ,"Justificativa Fatura"    ,"Justificativa Fatura", ""                     ,""          ,TODOS_MODULOS,""               ,""      ,1          ,""              ,""         ,""           ,""          ,"N"         ,"V"         ,"R"         ,""           ,""          ,""             ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"S"        ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   o:TableData( "SX3", {"E09"         ,"14"       ,"E09_JUSTI"  ,"M"       ,200          ,0            ,"Desc.Justif" ,"Desc.Justif","Desc.Justif"  ,"Desc.Justifica Fat. "  ,"Desc.Justifica Fat. "    ,"Desc.Justifica Fat. ", ""                     ,""          ,TODOS_MODULOS,""               ,""      ,1          ,""              ,""         ,""           ,""          ,"N"         ,"V"         ,"V"         ,""           ,""          ,""             ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"S"        ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   o:TableData( "SX3", {"E09"         ,"15"       ,"E09_ID   "  ,"C"       ,10           ,0            ,"Id C.Fiergs" ,"Id C.Fiergs","Id C.Fiergs"  ,"ID Cert.FIERGS"        ,"ID Cert.FIERGS"          ,"ID Cert.FIERGS"      , ""                     ,""          ,NAO_USADO    ,""               ,""      ,1          ,""              ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""           ,""          ,""             ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })
   
   o:TableData( "SX3", {"EEC"         ,"M1"       ,"EEC_INFCOF" ,"C"       ,6            ,0            ,"Inf.Adc.COF" ,"Inf.Adc.COF","Inf.Adc.COF"  ,"Inf.Adc.Cert.FIERGS "  ,"Inf.Adc.Cert.FIERGS "    ,"Inf.Adc.Cert.FIERGS ", ""                     ,""          ,TODOS_MODULOS,""               ,""      ,1          ,""              ,""         ,""           ,""          ,"N"         ,"V"         ,"R"         ,""           ,""          ,""             ,""             ,""             ,""           ,""        ,""          ,""          ,"6"         ,"S"        ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   o:TableData( "SX3", {"EEC"         ,"M2"       ,"EEC_VMDCOF" ,"M"       ,200          ,0            ,"Inf.Adc.COF" ,"Inf.Adc.COF","Inf.Adc.COF"  ,"Inf.Adc.Cert.FIERGS "  ,"Inf.Adc.Cert.FIERGS "    ,"Inf.Adc.Cert.FIERGS ", ""                     ,""          ,TODOS_MODULOS,""               ,""      ,1          ,""              ,""         ,""           ,""          ,"N"         ,"A"         ,"V"         ,""           ,""          ,""             ,""             ,""             ,""           ,"lALTERA" ,""          ,""          ,"6"         ,"S"        ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   
   //LGS-04/03/2016 - Verifica se é norma para acordo comum
   o:TableData( "SX3", {"EEI"         ,"13"       ,"EEI_ACOCOM" ,"C"       ,1            ,0            ,"AC.M.Comum"  ,"AC.M.Comum" ,"AC.M.Comum"   ,"Acordo Merc. Comum"    ,"Acordo Merc. Comum"      ,"Acordo Merc. Comum"  , ""                     ,""          ,TODOS_MODULOS,"2"              ,""      ,1          ,""              ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,"1=SIM;2=NAO"  ,"1=SIM;2=NAO"  ,"1=SIM;2=NAO"  ,""           ,""        ,""          ,""          ,""          ,"S"        ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   
      
   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"                     })
   o:TableData(  "HELP" ,{"Y0_ROTINA" ,"Rotina que gravou o arquivo"  })
   o:TableData(  "HELP" ,{"YU_ORIGEM" ,"Modulo de origem"             })
   o:TableData(  "HELP" ,{"E09_JUSTI" ,"Justificativa da Fatura"      })
   o:TableData(  "HELP" ,{"E09_INFJUS","Justificativa da Fatura"      })
   o:TableData(  "HELP" ,{"E09_ID"    ,"ID Cert. Ori. Fiergs"         })
   o:TableData(  "HELP" ,{"EEC_INFCOF","Informações Adicionais FIERGS"})
   o:TableData(  "HELP" ,{"EEC_VMDCOF","Informações Adicionais FIERGS"})
   o:TableData(  "HELP" ,{"EEI_ACOCOM","Verifica se é acordo para mercado comum"})
   
   o:TableStruct("SX3",{"X3_ARQUIVO"  ,"X3_CAMPO"   ,"X3_VALID"                                                ,"X3_CBOX"         ,"X3_CBOXSPA"      ,"X3_CBOXENG"      },2)
   o:TableData( "SX3", {"SYU"         ,"YU_TIP_CAD" ,'Pertence("12356789AB") .AND. EICTE110Tipo(M->YU_TIP_CAD)' ,"#TE110GeraBox()" ,"#TE110GeraBox()" ,"#TE110GeraBox()" })
   
   o:TableStruct("SX3",{"X3_ARQUIVO"  ,"X3_CAMPO"   ,"X3_TAMANHO" },2)
   o:TableData( "SX3", {"SYU"         ,"YU_GIP_1"   ,15           })
   o:TableData( "SX3", {"SYU"         ,"YU_DESP"    ,15           })
   o:TableData( "SX3", {"E09"         ,"E09_ARQUIV" ,25           })
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_GRPSXG"},2)
   o:TableData("SX3"  ,{"YU_DESP"   ,"001"  })
   
   o:TableStruct("SX5",{"X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI"                               ,"X5_DESCSPA"                              ,"X5_DESCENG"}) 
   o:TableData(  "SX5",{""         , "00"      ,"E7"      ,"FIERGS - Unidades Emissoras"             ,"FIERGS - Unidades Emissoras"             ,"FIERGS - Unidades Emissoras"	})
   
   o:TableData(  "SX5",{""         , "E7"      ,"1"      ,"CIERGS - Porto Alegre"                    ,"CIERGS - Porto Alegre"                   ,"CIERGS - Porto Alegre"		})
   o:TableData(  "SX5",{""         , "E7"      ,"41"     ,"ACINH - Novo Hamburgo"                    ,"ACINH - Novo Hamburgo"                   ,"ACINH - Novo Hamburgo"		})
   o:TableData(  "SX5",{""         , "E7"      ,"61"     ,"CICCAX - Caxias do Sul"                   ,"CICCAX - Caxias do Sul"                  ,"CICCAX - Caxias do Sul"		})
   o:TableData(  "SX5",{""         , "E7"      ,"62"     ,"ACIGRA - Gravataí"                        ,"ACIGRA - Gravataí"                       ,"ACIGRA - Gravataí"				})
   o:TableData(  "SX5",{""         , "E7"      ,"63"     ,"ACIAP - Horizontina"                      ,"ACIAP - Horizontina"                     ,"ACIAP - Horizontina"			})
   o:TableData(  "SX5",{""         , "E7"      ,"64"     ,"CACIVA - Venâncio Aires"                  ,"CACIVA - Venâncio Aires"                 ,"CACIVA - Venâncio Aires"		})
   o:TableData(  "SX5",{""         , "E7"      ,"66"     ,"CICBG - Bento Gonçalves"                  ,"CICBG - Bento Gonçalves"                 ,"CICBG - Bento Gonçalves"		})
   o:TableData(  "SX5",{""         , "E7"      ,"67"     ,"CIPEL - Pelotas"                          ,"CIPEL - Pelotas"                         ,"CIPEL - Pelotas"				})
   o:TableData(  "SX5",{""         , "E7"      ,"68"     ,"ACISB - São Borja"                        ,"ACISB - São Borja"                       ,"ACISB - São Borja"				})
   o:TableData(  "SX5",{""         , "E7"      ,"69"     ,"ACISC - Santa Cruz do Sul"                ,"ACISC - Santa Cruz do Sul"               ,"ACISC - Santa Cruz do Sul"	})
   o:TableData(  "SX5",{""         , "E7"      ,"70"     ,"ACILVT - Santana do Livramento"           ,"ACILVT - Santana do Livramento"          ,"ACILVT - Santana do Livramento"})
   o:TableData(  "SX5",{""         , "E7"      ,"71"     ,"ACISAP - Santa Rosa"                      ,"ACISAP - Santa Rosa"                     ,"ACISAP - Santa Rosa"			})
   o:TableData(  "SX5",{""         , "E7"      ,"72"     ,"CICSVP - Taquara"                         ,"CICSVP - Taquara"                        ,"CICSVP - Taquara"				})
   o:TableData(  "SX5",{""         , "E7"      ,"73"     ,"ACIU - Uruguaiana"                        ,"ACIU - Uruguaiana"                       ,"ACIU - Uruguaiana"				})
   o:TableData(  "SX5",{""         , "E7"      ,"74"     ,"ACIPAN - Panambí"                         ,"ACIPAN - Panambí"                        ,"ACIPAN - Panambí"				})
   o:TableData(  "SX5",{""         , "E7"      ,"75"     ,"ACICAC - Cachoeirinha"                    ,"ACICAC - Cachoeirinha"                   ,"ACICAC - Cachoeirinha"		})
   o:TableData(  "SX5",{""         , "E7"      ,"76"     ,"ACIMON - Montenegro"                      ,"ACIMON - Montenegro"                     ,"ACIMON - Montenegro"			})
   o:TableData(  "SX5",{""         , "E7"      ,"101"    ,"CNS - Canoas"                             ,"CNS - Canoas"                            ,"CNS - Canoas"					})
   o:TableData(  "SX5",{""         , "E7"      ,"121"    ,"S.LEO - São Leopoldo"                     ,"S.LEO - São Leopoldo"                    ,"S.LEO - São Leopoldo"			})
Return

*---------------------------*
Static Function AtuMenuFIESP()
*---------------------------*
Local hFile, hFile2, nScan
Local cBuffer    := ""
Local nSize      := 0
Local nInc       := 0
Local cLine      := ""
Local aMenu      := {}
Local nLidos     := 0
Local cRet       := ""
Local aNewMenu   := ""
Private cModulo  := ""
Private cFile    := ""

Begin Sequence
   
   cModulo := "sigaeec" //Exportação
   cFile := cModulo + ".xnu"//Seleciona o arquivo de menu a ser alterado.
   hFile := fOpen(cFile,FO_READWRITE+FO_EXCLUSIVE)
   IF fError() <> 0
      MsgStop("Não foi possível abrir o arquivo de menu.","Aviso")
      lRet := .F.
      Break
   Endif
   //Verifica o Tamanho total do arquivo
   nSize := fSeek(hFile,0,2)
   //Posiciona no Inicio do Arquivo
   FSeek(hFile,0)         
   
   Do While nLidos < nSize
      nLidos += LerLinha(hFile,@cLine,nSize)
      IF Empty(cLine)
         Loop
      Endif
      aAdd(aMenu,Alltrim(cLine)) 
   EndDo
   
   //Fecha arquivo
   FClose(hFile)
   nScan := aScan(aMenu,{|x|x == '			<Title lang="pt">Fiesp</Title>'})
   If nScan > 0
      aMenu[nScan]   := '			<Title lang="pt">Int.Cert.Origem</Title>'
      aMenu[nScan+1] := '			<Title lang="es">Int.Cert.Origem</Title>'
      aMenu[nScan+2] := '			<Title lang="en">Int.Cert.Origem</Title>'      
   Else
      aNewMenu := {}
      /******    Menu Principal    ******/
      AAdd(aNewMenu,TA1+'<Menu Status="Enable">')
      AAdd(aNewMenu,TA2+'<Title lang="pt">Int.Cert.Origem</Title>')
      AAdd(aNewMenu,TA2+'<Title lang="es">Int.Cert.Origem</Title>') 
      AAdd(aNewMenu,TA2+'<Title lang="en">Int.Cert.Origem</Title>')
      AAdd(aNewMenu,TA1+'</Menu>')
      AddMenu(aMenu,"<Function>EECEI100</Function>","<Function>EECSI40A</Function>",aNewMenu,@cRet,"Cert Teste")
   EndIf
   hFile2 := FCreate(cFile,0)
   //Renomeia o menu antigo
   FRename(cFile, cModulo + "_OLD.XNU")
   For nInc := 1 to Len(aMenu)
       cBuffer += aMenu[nInc] + ENTER
   Next
   Fwrite(hFile2,cBuffer,Len(cBuffer))
   FClose(hFile2)
      
   If Empty(cRet)
      cRet := "Menu do módulo sigaeec atualizado." + ENTER
   EndIf
End Sequence
Return cRet

*----------------------------------------*
Static Function LerLinha(hFile,cVar,nSize)
*----------------------------------------*
Local cBuffer := ""
Local cAux    := ""
Local nBytes  := BLOCK_READ
Local nEndLine:= 0
Local nPos    := 0

Begin Sequence 
   While (nEndLine := At(CRLF,cAux)) == 0 .And. (nPos:=fSeek(hFile,0,1))<nSize
      IF nBytes > (nSize-nPos)
         nBytes := (nSize-nPos)
      Endif
      cBuffer := Space(nBytes)
      fRead(hFile,@cBuffer,nBytes)
      cAux += cBuffer
   Enddo
   IF nPos < nSize
      nVolta := (Len(cAux)+1) - nEndLine
      nVolta -= 2
      fSeek(hFile,-nVolta,1)
      cVar := Substr(cAux,1,nEndLine-1)
   ELSE
      cVar := cAux
   ENDIF
End Sequence
Return Len(cVar)+2 // +2 por causa do CRLF 

*===========================================================================*
Static Function AddMenu(aMenu,cFunction,cFuncApos,aNewMenu,cRet,cDescr)
*============================================================================*
Local nPos
Local i
Local cMenu:= ""  

Begin Sequence
   If aScan(aMenu,{|e| Upper(StrTran(e,CHR(9),"")) == Upper(cFunction)}) == 0
      nPos := aScan(aMenu,{|e| Upper(StrTran(e,CHR(9),"")) == Upper(cFuncApos)})
      
      Do While nPos > 0
         If aMenu[nPos] == "		</Menu>"
            Exit
         Else
            nPos++
         EndIf
      EndDo
      
      If nPos > 0       
         //Insere logo depois do cFuncApos
         For i := 1 To Len(aNewMenu)
            aAdd(aMenu, Nil)//inserir nova posicao no final
            aIns(aMenu, nPos+i)
            aMenu[nPos+i] := aNewMenu[i]
         Next
         cRet += "Atualizado o menu: " + cDescr + ENTER
      Else
         cRet += "Erro na inclusão da opção '"+AllTrim(cDescr)+"': "
         cRet += "A opção '"+cFuncApos+"' não foi encontrada no menu " + ENTER
      EndIf
   Else
      cRet += "Não foi necessario a inclusão da opção: '"+AllTrim(cDescr)+"': "
   EndIf
End Sequence
Return 

*============================*
Static Function UE_CERT_ORI()
*============================*
Local cLog := ""
Local cTexto:= ""

Begin Sequence
   cTexto:= "Certificado de Origem - FIERGS"
   EEA->(DBSetOrder(1)) //EEA_FILIAL + EEA_COD + EEA_TIPDOC + EEA_IDIOMA
   If !EEA->(DBSeek(xFilial() + AVKey("F-001", "EEA_COD") + AVKey("2-Documento", "EEA_TIPDOC")))      
      EEA->(RecLock("EEA", .T.))
      EEA->EEA_COD   := "F-001"
      EEA->EEA_FASE  := "3" //Embarque
      EEA->EEA_TIPDOC:= "2-Documento"
      EEA->EEA_TITULO:= "Certificado Origem - FIERGS"
      EEA->EEA_CLADOC:= "4-Certificado de Origem"
      EEA->EEA_IDIOMA:= "PORT. -PORTUGUES"
      EEA->EEA_ARQUIV:= ""
      EEA->EEA_RDMAKE:= 'AE108FIERGS()'
      MSMM(EEA->EEA_CODMEM,,, cTexto, INCMEMO,,,"EEA", "EEA_CODMEM")
      EEA->(MsUnlock())
   EndIf                                                  
End Sequence
Return