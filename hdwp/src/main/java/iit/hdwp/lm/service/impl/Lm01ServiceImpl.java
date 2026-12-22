package iit.hdwp.lm.service.impl;

import java.util.List;

import iit.hdwp.cm.dao.Cm06DAO;
import iit.hdwp.cm.dao.Cm11DAO;
import iit.hdwp.cm.vo.CodeVO;
import iit.hdwp.lm.dao.Lm01DAO;
import iit.hdwp.lm.service.Lm01Service;
import iit.hdwp.lm.vo.LM01VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Lm01ServiceImpl extends EgovAbstractServiceImpl implements Lm01Service {

	@Autowired
	private Lm01DAO lm01DAO;

	@Autowired
	private Cm11DAO cm11DAO;

	@Autowired
	private Cm06DAO cm06DAO;

	@Override
	public int insertLabelReq(EgovMap map) throws Exception {
		//연구소 전체 자동 알림 → 없음
		//map.put("alertSe", "LM01");
		//map.put("alertUrl", "");
		//map.put("alertId", cm07DAO.alertCntInfoAllLabSave(map));
		map.put("smsId", cm06DAO.smsInfoSave(map));
		return lm01DAO.insertLabelReq(map);
	}

	@Override
	public List<LM01VO> selectLmLabelReqList(EgovMap map) throws Exception {
		return lm01DAO.selectLmLabelReqList(map);
	}

	@Override
	public int deleteLmLabelReq(EgovMap map) throws Exception {
		//COUNT알람 감소 - 확인일시 등 (삭제할 때 카운트 사라져야 하니까?)
		//cm07DAO.alertCntInfoConfmDtUpdate(map);
		cm11DAO.apprLineDtlAllDelete(map);
		cm06DAO.smsInfoAllDelete(map);
		return lm01DAO.deleteLmLabelReq(map);
	}

	@Override
	public LM01VO selectLmLabelReqDetail(EgovMap map) throws Exception {
		//알람 confirm date update
		if(map.get("userId") != null && map.get("reqUserId") != null && map.get("userId").equals(map.get("reqUserId")))
			lm01DAO.updateLmConfirmDate(map);
		return lm01DAO.selectLmLabelReqDetail(map);
	}

	@Override
	public int insertLmLabelMst(EgovMap map) throws Exception {
		int value = 0;
		if(map.get("addGridList") != null)
			value = lm01DAO.insertLmLabelMst(map);
		if(map.get("updateGridList") != null)
			value = lm01DAO.updateLmLabelMst(map);
		if(map.get("delGridList") != null)
			value = lm01DAO.deleteLmLabelMst(map);
		return value;
	}

	@Override
	public List<LM01VO> selectLableMstList(EgovMap map) throws Exception {
		return lm01DAO.selectLableMstList(map);
	}

	@Override
	public List<LM01VO> selectLableDtlList(EgovMap map) throws Exception {
		return lm01DAO.selectLableDtlList(map);
	}

	@Override
	public int lmLabelDtlsave(EgovMap map) throws Exception {
		if(map.get("labelCd") == null || "".equals(map.get("labelCd")))
			return 0;
		int value = 0;
		if(map.get("labelIemSeq") == null || "".equals(map.get("labelIemSeq")))
			value = lm01DAO.insertLmLabelDtl(map);
		else
			value = lm01DAO.updateLmLabelDtl(map);
		return value;
	}

	@Override
	public List<LM01VO> selectLabelCdCombo(EgovMap map) throws Exception {
		return lm01DAO.selectLabelCdCombo(map);
	}

	@Override
	public List<LM01VO> selectLmLabelReqDtlList(EgovMap map) throws Exception {
		return lm01DAO.selectLmLabelReqDtlList(map);
	}

	@Override
	public List<LM01VO> selectLmLabelDtlList(EgovMap map) throws Exception {
		return lm01DAO.selectLmLabelDtlList(map);
	}

	@Override
	public int lm0101ASave(EgovMap map) throws Exception {
		int value = 0;
		//sms 저장
		map.put("smsId", cm06DAO.smsInfoSave(map));
		//결재
		map.put("apprId", cm11DAO.apprLineDtlSave(map));
		//표시사항의뢰update
		value = lm01DAO.updateLmLabelReq(map);

		if(map.get("addGridList") != null) {
			//표시사항상세 delete
			value = lm01DAO.deleteLmLabelReqDtl(map);
			//표시사항상세 insert
			value = lm01DAO.insertLmLabelReqDtl(map);
		}
		return value;
	}

	@Override
	public int lm0101RSave(EgovMap map) throws Exception {
		int value = 0;

		//표시사항의뢰update
		value = lm01DAO.updateLmLabelReqDetail(map);

		//sms 저장
		map.put("smsId", cm06DAO.smsInfoSave(map));

		if(map.get("addGridList") != null) {
			//표시사항상세 delete
			value = lm01DAO.deleteLmLabelReqDtl(map);
			//표시사항상세 insert
			value = lm01DAO.insertLmLabelReqDtl(map);
		}
		return value;
	}

	@Override
	public int updateLmExmntId(EgovMap map) throws Exception {
		return lm01DAO.updateLmExmntId(map);
	}

	@Override
	public int reqUserIdSave(EgovMap map) throws Exception {
		return lm01DAO.reqUserIdSave(map);
	}

	@Override
	public LM01VO selectLmLabelAppr(EgovMap egovMap) throws Exception{
		return lm01DAO.selectLmLabelAppr(egovMap);
	}
	@Override
	public List<LM01VO> selectLmLabelReqDtlListAppr(EgovMap map) throws Exception{
		return lm01DAO.selectLmLabelReqDtlListAppr(map);
	}

	@Override
	public List<CodeVO> selectListPrdBigOrder(EgovMap map) throws Exception {
		List<CodeVO> codeList = lm01DAO.selectListKaPrdBigOrder(map);
		codeList.addAll(lm01DAO.selectListKdPrdBigOrder(map));
		return codeList;
	}

	@Override
	public List<EgovMap> selectListKaPrdlstSe(EgovMap map) throws Exception {
		return lm01DAO.selectListKaPrdlstSe(map);
	}

	@Override
	public List<EgovMap> selectListKdPrdlstSe(EgovMap map) throws Exception {
		return lm01DAO.selectListKdPrdlstSe(map);
	}

	@Override
	public int updateLabelOrderLst(EgovMap map) throws Exception {
		int value = lm01DAO.updateLabelOrderLst(map);
		return 1;
	}
}
