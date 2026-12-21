package iit.hdLims.ad.service.impl;

import java.util.ArrayList;
import java.util.List;

import iit.hdLims.ad.dao.Ad01DAO;
import iit.hdLims.ad.service.Ad01Service;
import iit.hdLims.ad.vo.Ad01Sub02VO;
import iit.hdLims.ad.vo.Ad01VO;
import iit.hdLims.ar.dao.Ar09DAO;
import iit.hdLims.ar.dao.Ar10DAO;
import iit.hdLims.ar.vo.ArItmVO;
import iit.hdLims.ar.vo.ArReqVO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ad01ServiceImpl extends EgovAbstractServiceImpl implements Ad01Service {

	@Autowired
	private Ad01DAO ad01DAO;

	@Autowired
	private Ar09DAO ar09DAO;

	@Autowired
	private Ar10DAO ar10DAO;

	@Override
	public List<ArReqVO> selectListInputReq(EgovMap map) throws Exception {
		return ar09DAO.selectListInputReq(map);
	}

	@Override
	public List<ArItmVO> selectListInputItmGrp(EgovMap egovMap) throws Exception {
		return ar10DAO.selectListInputItmGrp(egovMap);
	}

	@Override
	public List<ArItmVO> selectListInputItmGrpAd(EgovMap egovMap) throws Exception {
		return ad01DAO.selectListInputItmGrpAd(egovMap);
	}

	@Override
	public List<Ad01VO> selectListInputSmp(EgovMap map) throws Exception {
		return ad01DAO.selectListInputSmp(map);
	}

	@Override
	public List<Ad01VO> selectMcrnDiarDtlLst(EgovMap map) throws Exception {
		return ad01DAO.selectMcrnDiarDtlLst(map);
	}

	@Override
	public int adMcrnDiarSave(EgovMap map) throws Exception {
		int value = 0;
		//저장전 저장타입 확인 - 이미 저장한 사람이 있을수도 있음...
		map.put("saveType", ad01DAO.selectMctnDiarSaveType(map));

		if(map.get("saveType") != null && "II".equals(map.get("saveType")))
			value = ad01DAO.insertMctnDiar(map);
		else if(map.get("saveType") != null && "UI".equals(map.get("saveType")))
			value = ad01DAO.updateMctnDiar1(map);
		else if(map.get("saveType") != null && "UU".equals(map.get("saveType")))
			value = ad01DAO.updateMctnDiar2(map);

		value = 1;
		return value;
	}

	@Override
	public List<Ad01Sub02VO> selectAd0101PLst(EgovMap map) throws Exception {
		List<EgovMap> list = new ArrayList<EgovMap>();
		for(int i=0; i<20; i++) {
			EgovMap nMap = new EgovMap();
			nMap.put("num",i);
			nMap.put("numCode","A"+i);
			list.add(nMap);
		}
		map.put("list", list);
		return ad01DAO.selectAd0101PLst(map);
	}

	@Override
	public int deleteAdMcrnDiarSDtl(EgovMap map) throws Exception {
		int value = 0;
		value = ad01DAO.deleteAdMcrnDiarDtl(map);
		value = ad01DAO.updateAdMcrnDiarVeriDt(map);
		return value;
	}

	@Override
	public String checkArReqState(EgovMap map) throws Exception {
		return ad01DAO.checkArReqState(map);
	}

	@Override
	public EgovMap selectAd0101Pdefault(EgovMap map) throws Exception {
		return ad01DAO.selectAd0101Pdefault(map);
	}

	@Override
	public List<Ad01Sub02VO> selectAd0101PLst2(EgovMap map) throws Exception {
		List<EgovMap> list = new ArrayList<EgovMap>();
		for(int i=0; i<20; i++) {
			EgovMap nMap = new EgovMap();
			nMap.put("num",i);
			nMap.put("numCode","A"+i);
			list.add(nMap);
		}
		map.put("list", list);
		return ad01DAO.selectAd0101PLst2(map);
	}
	@Override
	public String selectAd0101PEtc(EgovMap map) throws Exception {
		return ad01DAO.selectAd0101PEtc(map);
	}
}
