package iit.hdLims.om.service.impl;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.om.dao.Om01DAO;
import iit.hdLims.om.service.Om01Service;
import iit.hdLims.om.vo.Om01VO;
import iit.hdLims.om.vo.Om10VO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class Om01ServiceImpl extends EgovAbstractServiceImpl implements Om01Service {
    @Autowired
    private Om01DAO dao;

    @Override
    public List<Om01VO> selectOm0101MList(EgovMap map) {
        return dao.selectOm0101MList(map);
    }

    @Override
    public List<Om10VO> selectOm0102DList(EgovMap map) {
        return dao.selectOm0102DList(map);
    }

    @Override
    public EgovMap selectOm0101D(EgovMap map) {
        EgovMap rMap = dao.selectOm0101D(map);
        if (rMap == null) {
            rMap = new EgovMap();
        }
        return rMap;
    }

    @Override
    public int saveOm0101D(EgovMap map) {
        int value = 0;
        if (map.get("mtlrCd") != null && !map.get("mtlrCd").equals("")) {
            value = dao.updateOm0101D(map);
        } else {
            value = dao.insertOm0101D(map);
        }
        return value;
    }

    @Override
    public int updateOm0102Dlst(EgovMap map) {
        int value = 0;
        value = dao.updateOm0102Dlst(map);
        dao.updateOm0102Dlst_2(map);
        value = 1;
        return value;
    }
}
