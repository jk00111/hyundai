package iit.hdLims.rs.service.impl;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.rs.dao.Rs03DAO;
import iit.hdLims.rs.service.Rs03Service;
import iit.hdLims.rs.vo.Rs05SubVO;
import iit.hdLims.rs.vo.Rs05VO;
import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class Rs03ServiceImpl extends EgovAbstractServiceImpl implements Rs03Service {
    @Autowired
    private Rs03DAO dao;

    @Override
    public List<Rs05VO> selectRsStrinDiarCnfmList(EgovMap map) throws Exception {
        return dao.selectRsStrinDiarCnfmList(map);
    }

    @Override
    public int updateRs0301McnfmLst(EgovMap map) throws Exception {
        int value = 0;
        value = dao.updateRs0301McnfmLst(map);
        value = 1;
        return value;
    }

    @Override
    public Integer updateRs0301SkillId(Rs05VO vo) {
        List<Rs05SubVO> voList = vo.getUptDiarDtlList();
        int result = 0;

        for (Rs05SubVO subVO : voList) {
            updateApproved(subVO);
        }
        result += dao.updateStatusToChecked();
        return result;
    }

    private void updateApproved(Rs05SubVO vo) {
        if (vo.getSkilId() != null) {
            dao.updateSkill(vo);
            return;
        }
        if (vo.getSubstId() != null) {
            dao.updateSubst(vo);
            return;
        }
        if (vo.getSkil2Id() != null) {
            dao.updateSkill2(vo);
            return;
        }
        if (vo.getSubst2Id() != null) {
            dao.updateSubst2(vo);
        }
    }
}
