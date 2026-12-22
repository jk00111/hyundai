package iit.hdLims.om.service.impl;

import java.util.List;

import iit.hdLims.om.dao.Om08DAO;
import iit.hdLims.om.service.Om08Service;
import iit.hdLims.om.vo.Om07VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Om08ServiceImpl extends EgovAbstractServiceImpl implements Om08Service {
	@Autowired
	private Om08DAO om08DAO;

	@Override
	public List<EgovMap> selectOmMtlrIvtrOutList(EgovMap map) throws Exception {
		List<EgovMap> list = om08DAO.selectOmMtlrIvtrOutList(map);
		/*
		if(list != null && list.size() > 0) {
			//빠른 유통기한 추가
			EgovMap map2 = new EgovMap();
			map2.put("list", list);
			List<EgovMap> list2 = om08DAO.selectOmMtlrIvtrOutList2(map2);
			if(list2 != null && list2.size() > 0)
				list.addAll(list2);
		}
		*/
		return list;
	}

	@Override
	public int updateOmMtlrIvtrOutLst(EgovMap map) throws Exception {
		int value = 0;
		value = om08DAO.updateOmMtlrIvtrOutLst(map);
		value = 1;
		return value;
	}
}
