package iit.hdwp.ra.service.impl;

import java.util.List;

import iit.hdwp.ra.dao.Ra02DAO;
import iit.hdwp.ra.service.Ra02Service;
import iit.hdwp.ra.vo.Ra02VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ra02ServiceImpl extends EgovAbstractServiceImpl implements Ra02Service {

	@Autowired
    private Ra02DAO Ra02dao;

	@Override //가접수
	public int vrtlReqSave(EgovMap map) {

			map.put("vrtlReqIdx", Ra02dao.avVrtlReqSave(map));
			int value = Ra02dao.vrtlReqSave(map);
		return value;

	}

	@Override //가접수
	public int avVrtlReqSave(EgovMap map) {
		return  Ra02dao.avVrtlReqSave(map);
	}

	@Override //시험의뢰 시료
	public int vrtlReqSaveSampleReal(EgovMap map) {

			map.put("reqNo", Ra02dao.vrtlReqSaveReal(map));
			int value = Ra02dao.vrtlReqSaveSampleReal(map);
		return value;

	}

	@Override //시험의뢰 의뢰정보
	public int vrtlReqSaveReal(EgovMap map) {
		return  Ra02dao.vrtlReqSaveReal(map);
	}


	@Override
	public int vrtlReqModify(EgovMap map) {
		if(map.get("delGridData") != null)
			Ra02dao.delGridData(map);
		if(map.get("addGridDataInsert") != null)
			Ra02dao.addGridDataInsert(map);
		if(map.get("updateGridData") != null)
			Ra02dao.updateGridData(map);
		return  Ra02dao.vrtlReqModify(map);
	}

	@Override
	public int vrtlReqDelete(EgovMap map) {
		return  Ra02dao.vrtlReqDelete(map);
	}

	@Override
	public int reqNoSave(EgovMap map) {
		return  Ra02dao.reqNoSave(map);
	}

	@Override
	public List<Ra02VO> avVrtlReqSelect(EgovMap map) {
		return Ra02dao.avVrtlReqSelect(map);

	}

	@Override
	public List<Ra02VO> sampleGridList(EgovMap map) {
		return Ra02dao.sampleGridList(map);

	}
}
