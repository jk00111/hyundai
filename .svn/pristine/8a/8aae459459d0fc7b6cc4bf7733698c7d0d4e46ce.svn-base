package iit.hdLims.om.service.impl;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.cm.vo.CodeVO;
import iit.hdLims.om.dao.Om10DAO;
import iit.hdLims.om.service.Om10Service;
import iit.hdLims.om.vo.Om10VO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class Om10ServiceImpl extends EgovAbstractServiceImpl implements Om10Service {
    @Autowired
    private Om10DAO dao;

    @Override
    public List<Om10VO> selectOmMtlrClList(EgovMap map) {
        return dao.selectOmMtlrClList(map);
    }

    @Override
    public int omMtlrClSave(EgovMap map) {
        int value;
        if (map.get("addLst") != null) {
            value = dao.insertOmMtlrClLst(map);
        }
        if (map.get("uptLst") != null) {
            value = dao.updateOmMtlrClLst(map);
        }
        value = 1;
        return value;
    }

    @Override
    public List<CodeVO> selectOmMtlrClCombo(EgovMap map) throws Exception {
        return dao.selectOmMtlrClCombo(map);
    }

    @Override
    public List<Om10VO> selectHomsList(EgovMap map) {
        return dao.selectHomsList(map);
    }

    @Override
    public List<Om10VO> selectOmMtlrMstList(EgovMap map) {
        return dao.selectOmMtlrMstList(map);
    }

    @Override
    public int omMtlrMstSave(EgovMap map) {
        int value = 0;
        if (map.get("addMlst") != null) {
            value += dao.insertOmMtlrMstLst(map);
        }
        if (map.get("uptMlst") != null) {
            value += dao.updateOmMtlrMstLst(map);
        }
        return value;
    }
}