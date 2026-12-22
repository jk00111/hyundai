package iit.hdwp.sc.service.impl;

import java.util.List;

import iit.hdwp.cm.dao.Cm06DAO;
import iit.hdwp.cm.dao.Cm07DAO;
import iit.hdwp.cm.dao.Cm11DAO;
import iit.hdwp.sc.dao.Sc02DAO;
import iit.hdwp.sc.service.Sc02Service;
import iit.hdwp.sc.vo.Sc02VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sc02ServiceImpl extends EgovAbstractServiceImpl implements Sc02Service {

	@Autowired
	private Sc02DAO sc02DAO;

	@Autowired
	private Cm07DAO cm07DAO;

	@Autowired
	private Cm11DAO cm11DAO;

	@Autowired
	private Cm06DAO cm06DAO;

	@Override
	public List<Sc02VO> selectScDiatyChckList(EgovMap map) throws Exception {
		return sc02DAO.selectScDiatyChckList(map);
	}

	@Override
	public List<Sc02VO> selectSc0201IDiaryChckIemList(EgovMap map) throws Exception {
		return sc02DAO.selectSc0201IDiaryChckIemList(map);
	}

	@Override
	public EgovMap sc0201Isave(EgovMap map) throws Exception {
		//alert Id 저장
		map.put("alertId", cm07DAO.alertInfoSave(map));
		//sms Id 저장
		map.put("smsId", cm06DAO.smsInfoSave(map));
		//일일점검등록
		int value = 0;
		if(map.get("diaryChckIdx") != null && !"".equals(map.get("diaryChckIdx")))
			value = sc02DAO.updateSc0201I(map);
		else
			value = sc02DAO.insertSc0201I(map);

		EgovMap rMap = new EgovMap();
		rMap.put("diaryChckIdx", map.get("diaryChckIdx"));
		rMap.put("alertId", map.get("alertId"));
		rMap.put("smsId", map.get("smsId"));
		rMap.put("violtFileId", map.get("violtFileId"));
		rMap.put("fileId", map.get("fileId"));

		return rMap;
	}

	@Override
	public boolean sc0201ICheckSave(EgovMap map) throws Exception {
		boolean value = true;
		if(sc02DAO.sc0201ICheckSave(map) > 0)
			value = false;
		return value;
	}

	@Override
	public int scDiaryChckDelete(EgovMap map) throws Exception {
		//알람
		cm07DAO.alertInfoAllDelete(map);
		//결재
		cm11DAO.apprLineDtlAllDelete(map);
		//SMS
		cm06DAO.smsInfoAllDelete(map);
		return sc02DAO.scDiaryChckDelete(map);
	}

	@Override
	public int sc0201MSave(EgovMap map) throws Exception {
		//알림, SMS저장
		map.put("alertId", cm07DAO.alertInfoSave(map)); //??? 등록되자 마자 update되서 감소될텐데..??
		map.put("smsId", cm06DAO.smsInfoSave(map));
		//결재
		map.put("apprId", cm11DAO.apprLineDtlSave(map));
		//COUNT알람 감소 - 확인일시 등록
		System.err.println("alertId:::::" + map.get("alertId"));
		cm07DAO.alertCntInfoConfmDtUpdate(map);
		return sc02DAO.sc0201MSave(map);
	}

	@Override
	public int sc0201MTempSave(EgovMap map) throws Exception {
		//알림, SMS저장
		map.put("alertId", cm07DAO.alertInfoSave(map));
		map.put("smsId", cm06DAO.smsInfoSave(map));

		//System.out.println("88889990000:::"+map.get("labSeYn"));
		//조치사항 등록시 알림 감소
		if(map.get("tkawyState") != null && !map.get("tkawyState").toString().equals("P19001"))
			cm07DAO.alertCntInfoConfmDtUpdate(map);

		//결재 저장 없이 본문만 저장 진행..
		return sc02DAO.sc0201MSave(map);
	}
	@Override
	public Sc02VO selectScDiatyAppr(EgovMap egovMap) throws Exception{
		return sc02DAO.selectScDiatyAppr(egovMap);
	}

	@Override
	public int updateSc0201Mmanagt(EgovMap map) throws Exception {
		//COUNT알람 감소 - 확인일시 등록
		System.err.println("alertId:::::" + map.get("alertId"));
		cm07DAO.alertCntInfoConfmDtUpdate(map);

		return sc02DAO.updateSc0201Mmanagt(map);
	}

	@Override
	public int fileSave(EgovMap map) throws Exception {
		return sc02DAO.fileSave(map);
	}

}
