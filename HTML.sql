SELECT 
ap.DT_ALERTA,
OBTER_NOME_ESTAB(ap.CD_ESTABELECIMENTO) AS local,
OBTER_NOME_PF(AP.CD_PESSOA_FISICA)NM_PACIENTE,
(
  SELECT ap2.nr_atendimento
  FROM atendimento_paciente ap2
  WHERE ap2.cd_pessoa_fisica = ap.cd_pessoa_fisica
  ORDER BY ap2.dt_entrada DESC
  FETCH FIRST ROW ONLY
) NR_ATENDIMENTO,
upper(ap.DS_ALERTA) alerta,
UPPER(obter_nome_usuario(ap.NM_USUARIO_NREC)) medico
FROM ALERTA ap
WHERE ap.NR_SEQ_TIPO_ALERTA = 0
AND ap.CD_ESTABELECIMENTO IN 000
ORDER BY 2
