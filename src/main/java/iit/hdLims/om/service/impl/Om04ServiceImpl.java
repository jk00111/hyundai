package iit.hdLims.om.service.impl;

import iit.hdLims.om.dao.Om04DAO;
import iit.hdLims.om.service.Om04Service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Om04ServiceImpl extends EgovAbstractServiceImpl implements Om04Service {
	@Autowired
	private Om04DAO om04DAO;

	@Override
	public int updateOmOrdrReqCnfmDt(EgovMap map) throws Exception {
		int value = 0;
		value = om04DAO.updateOmOrdrReqCnfmDt(map);
		//구매목록리스트가 다 확인 되었는지 return
		if(om04DAO.selectOmOrdrReqChekCnfmCnt(map) < 1) {
			value = om04DAO.updateOmOrdrInfoCnfmState(map);
			//실험단품재고로 등록 ..
			value = om04DAO.insertOmMtlrIvtr(map);
		}

		return value;
	}

	@Override
	public int rejectOmOrdrReqCnfm(EgovMap map) throws Exception {
		//기책 반려
		int value = 0;
		value = om04DAO.rejectOmOrdrReqCnfm(map);
		return value;
	}
}
