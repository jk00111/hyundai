package iit.hdLims.om.service.impl;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.om.dao.Om05DAO;
import iit.hdLims.om.service.Om05Service;
import iit.hdLims.om.vo.Om05VO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class Om05ServiceImpl extends EgovAbstractServiceImpl implements Om05Service {
    @Autowired
    private Om05DAO dao;

    @Override
    public List<Om05VO> selectOmOrdrDetailLst(EgovMap map) throws Exception {
        return dao.selectOmOrdrDetailLst(map);
    }

    @Override
    public List<Om05VO> selectOmOrdrReqDetailLst(EgovMap map) throws Exception {
        return dao.selectOmOrdrReqDetailLst(map);
    }

    @Override
    public int updateOmOrdrReqCnfm(EgovMap map) throws Exception {
        //확정수량 입력과 동시에 구매 승인 요청....
        int value = 0;
        value = dao.updateOmOrdrReqCnfm(map);
        //ORDR INFO 상태변경
        value = dao.updateOmOrdrInfoCnfm(map);
        value = 1;
        return value;
    }

    @Override
    public int updateOmOrdrOmsLink(EgovMap map) throws Exception {
        //확정수량 입력과 동시에 구매 승인 요청....
        int value = 0;
        value = dao.updateOmOrdrOmsLink(map);
        //ORDR INFO 상태변경
        //	value = om05DAO.updateOmOrdrOmsLink(map);
        value = 1;
        return value;
    }
	/*@Override
	public int rejectOmOrdrReqCnfm(EgovMap map) throws Exception {
		//구매요청 반려
		int value = 0;
		value = om05DAO.rejectOmOrdrReqCnfm(map);
		return value;
	}*/
}
