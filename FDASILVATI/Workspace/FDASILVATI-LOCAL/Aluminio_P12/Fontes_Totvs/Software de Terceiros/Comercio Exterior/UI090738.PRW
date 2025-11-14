/*
Funcao      : UI090738
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de gatilho e validação dos campos de banco/conta/agencia das tabelas SY5 e SA2
Autor       : Tamires Daglio Ferreira
Data/Hora   : 26/12/2011
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UI090738(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI090738(o)}} }
   oUpd:cTitulo    := "Ajustes no gatilho e validação dos campos Y5_BANCO e A2_BANCO"
   oUpd:cDescricao := "Este Update implementa uma melhoria no módulo de Importação (SIGAEIC) na rotina de Despachantes (EICA050) e na tabela de SY5 - Despachantes/Empresas para que ao selecionar um banco no campo Banco (Y5_BANCO) o sistema gatilhe automaticamente os campos Agencia (Y5_AGENCIA) e Conta (Y5_CONTA) e valide estes campos não permitindo que sejam digitados conteúdos não cadastrados."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UI090738(o)
*-------------------------*
  
   o:TableStruct("SX7",{"X7_CAMPO" ,"X7_SEQUENC" ,"X7_REGRA"             ,"X7_CDOMIN"  ,"X7_TIPO","X7_SEEK","X7_ALIAS" ,"X7_ORDEM"  ,"X7_CHAVE"  ,"X7_CONDIC"           ,"X7_PROPRI"})
   o:TableData("SX7"  ,{"Y5_BANCO" ,"001"        ,"BCOAGE(M->Y5_BANCO)"  ,"Y5_AGENCIA" ,"P"      ,"N"      ,""         ,"0"         ,""          ,""                    ,"S"        })
   o:TableData("SX7"  ,{"Y5_BANCO" ,"002"        ,"SA6->A6_NUMCON"       ,"Y5_CONTA"   ,"P"      ,"N"      ,""         ,"0"         ,""          ,""                    ,"S"        })
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"  ,"X3_F3" })
   o:TableData("SX3"  ,{"SY5"       ,"Y5_BANCO"  ,"SA6"   })
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"  ,"X3_USADO" })
   o:TableData("SX3"  ,{"SY5"       ,"Y5_CONTA"  ,TODOS_AVG  })   
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"    ,"X3_VALID"                                                            })
   o:TableData("SX3"  ,{"SY5"       ,"Y5_CONTA"    ,'Vazio() .or. ExistCpo("SA6",M->Y5_BANCO+M->Y5_AGENCIA+M->Y5_CONTA)'  })

RETURN 