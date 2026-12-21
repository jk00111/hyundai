package iit.hdLims.rs.service.impl;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.rs.dao.Rs01DAO;
import iit.hdLims.rs.service.Rs01Service;
import iit.hdLims.rs.vo.Rs01VO;
import iit.hdLims.rs.vo.Rs05VO;
import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class Rs01ServiceImpl extends EgovAbstractServiceImpl implements Rs01Service {

    private static final Logger log = LogManager.getLogger();

    @Autowired
    private Rs01DAO dao;

    @Override
    public int rs0101Psave(EgovMap map) throws Exception {
        int value = 0;
        if (map.get("saveType") != null && "I".equals(map.get("saveType")))
            value = dao.insertRs0101P(map);
        else if (map.get("saveType") != null && "U".equals(map.get("saveType")))
            value = dao.updateRs0101P(map);
        return value;
    }

    @Override
    public List<Rs01VO> selectRs0101Plist(EgovMap map) throws Exception {
        return dao.selectRs0101Plist(map);
    }

    @Override
    public List<Rs01VO> selectRs0102Plist(EgovMap map) throws Exception {
        return dao.selectRs0102Plist(map);
    }

    @Override
    public int rs0101Msave(EgovMap map) throws Exception {
        int value = 0;
        if (map.get("saveType") != null && "I".equals(map.get("saveType"))) {
            value = dao.insertRs0101M(map);
            dao.insertRs0101Msub(map);
        } else if (map.get("saveType") != null && "U".equals(map.get("saveType"))) {
            value = dao.updateRs0101M(map);
            dao.updateRs0101Msub(map);
        }

        return value;
    }

    @Override
    public List<Rs01VO> selectRs0101Mlist(EgovMap map) throws Exception {
        return dao.selectRs0101Mlist(map);
    }

    @Override
    public List<Rs01VO> selectRsStdList(EgovMap map) throws Exception {
        return dao.selectRsStdList(map);
    }

    @Override
    public List<Rs01VO> selectRsWorkList(EgovMap map) throws Exception {
        return dao.selectRsWorkList(map);
    }

    @Override
    public List<Rs01VO> selectRsPasgList(EgovMap map) throws Exception {
        return dao.selectRsPasgList(map);
    }

    @Override
    public int updateRs0201M(EgovMap map) throws Exception {
        int value = 0;
        if (map.get("stdSave") != null)
            dao.updateRsStrinStd(map);
        if (map.get("workSave") != null)
            dao.updateRsStrinWork(map);
        if (map.get("pasgSave") != null)
            dao.updateRsStrinPasg(map);
        value = 1;
        return value;
    }

    @Override
    public EgovMap selectRsStrinDiar(EgovMap map) throws Exception {
        return dao.selectRsStrinDiar(map);
    }

    @Override
    public int rs0103Psave(EgovMap map) throws Exception {
        if (map.get("saveType") != null && "C".equals(map.get("saveType")))
            dao.insertRsStrinDiar(map);
        else if (map.get("saveType") != null && "U".equals(map.get("saveType")))
            dao.updateRsStrinDiar(map);

        if (map.get("delDiarDtlList") != null)
            dao.deleteRsStrinDiarDtl(map);
        if (map.get("addDiarDtlList") != null)
            dao.insertRsStrinDiarDtl(map);
        if (map.get("uptDiarDtlList") != null)
            dao.updateRsStrinDiarDtl(map);

        //표준균주에 배지분석일지 ID UPDATE
        if (map.get("diarType") != null && "PCOU".equals(map.get("diarType")))
            dao.updateDiarRsStrinPcou(map);
        else if (map.get("diarType") != null && "STD".equals(map.get("diarType")))
            dao.updateDiarRsStrinStd(map);
        else if (map.get("diarType") != null && "WORK".equals(map.get("diarType")))
            dao.updateDiarRsStrinWork(map);

        return Integer.parseInt(map.get("strinDiarIdx").toString());
    }

    @Override
    public List<Rs05VO> selectRsStrinDiarDtl(EgovMap map) throws Exception {
        return dao.selectRsStrinDiarDtl(map);
    }

    @Override
    public boolean cofmRs0103P(EgovMap map) throws Exception {
        boolean value = false;
        if (dao.cofmRs0103P(map) > 0)
            value = true;
        return value;
    }

    @Override
    public int updateCofmRs0103P(EgovMap map) throws Exception {
        int value = 0;
        //저장 혹은 수정 후
        value = rs0103Psave(map);
        //승인 UPDATE
        value = dao.updateCofmRs0103P(map);
        return Integer.parseInt(map.get("strinDiarIdx").toString());
    }

    @Override
    public List<Rs01VO> selectRs0104P(Rs01VO vo) {
        return dao.selectRs0104P(vo);
    }
}
