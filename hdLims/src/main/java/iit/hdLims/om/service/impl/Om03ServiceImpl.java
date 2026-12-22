package iit.hdLims.om.service.impl;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.om.dao.Om03DAO;
import iit.hdLims.om.service.Om03Service;
import iit.hdLims.om.vo.Om02VO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class Om03ServiceImpl extends EgovAbstractServiceImpl implements Om03Service {
    @Autowired
    private Om03DAO dao;

    @Override
    public List<Om02VO> selectMyOmMtlrMstLst(EgovMap map) throws Exception {
        return dao.selectMyOmMtlrMstLst(map);
    }

    @Override
    public List<Om02VO> selectOmOrdrReqLst(EgovMap map) throws Exception {
        return dao.selectOmOrdrReqLst(map);
    }

    @Override
    public int omOrdrReqSave(EgovMap map) throws Exception {
        int value = 0;
        if (map.get("delGrid") != null) {
            value += dao.deleteOmOrdrReq(map);
            System.out.println("1. value = " + value);
        }
        if (map.get("addGrid") != null) {
            value += dao.insertOmOrdrReq(map);
            System.out.println("2. value = " + value);

        }
        if (map.get("uptGrid") != null) {
            value += dao.updateOmOrdrReq(map);
            System.out.println("3. value = " + value);
        }
        return value;
    }
}
