package iit.hdLims.ar.service.impl;

import iit.hdLims.ar.dao.Ar01DAO;
import iit.hdLims.ar.service.Ar01Service;
import iit.hdLims.ar.vo.ArItmVO;
import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.ar.vo.ArSmpVO;
import iit.hdLims.sm.service.Sm12Service;
import iit.hdLims.util.CommonUtil;

import java.util.List;

import org.apache.logging.log4j.util.Strings;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.fasterxml.jackson.core.type.TypeReference;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ar01ServiceImpl extends EgovAbstractServiceImpl implements Ar01Service {

	@Autowired
	private Ar01DAO ar01DAO;

	@Autowired
	private Sm12Service sm12Service;

	@Override
	public ArReqVO selectArReq(EgovMap map) throws Exception {
		ArReqVO arReqVO = new ArReqVO();//ar01DAO.selectArReq(map);
		String reqNo = (String) map.get("reqNo");
		if(Strings.isNotEmpty(reqNo)){
			arReqVO = (ArReqVO) CommonUtil.mapToObject(ar01DAO.selectArReq(map), ArReqVO.class) ;
		}

		arReqVO.setLabLst(ar01DAO.selectListArLabDept(map));
		arReqVO.setScrInfoLst(ar01DAO.selectListScrInfo(map));

		return arReqVO;
	}

	@Override
	public List<ArSmpVO> selectListSmp(EgovMap egovMap) throws Exception {
		return ar01DAO.selectListArSmp(egovMap);
	}

	@Override
	public List<ArItmVO> selectListItm(EgovMap egovMap) throws Exception {
		return ar01DAO.selectListArItm(egovMap);
	}

	@Override
	public List<ArReqVO> selectListReq(EgovMap egovMap) throws Exception {
		return ar01DAO.selectListArReq(egovMap);
	}

	@Override
	public ArReqVO saveArReq(EgovMap egovMap) throws Exception {
		ArReqVO reqVO = new ArReqVO();
		String reqNo = (String)egovMap.get("reqNo");

		// 수수료 타입이 항목수수료인경우 에만 항목 수수료 SUM 값을 업데이트
		String reqFeeType = (String) egovMap.get("reqFeeType");
		if("2".equals(reqFeeType)){
			Integer reqFee = ar01DAO.selectItmFeeSUm(egovMap);
			egovMap.put("reqFee", reqFee);
			reqVO.setReqFee(reqFee);
		}

		// 의뢰 배정인 경우 접수부서에 (체크된 부서 = 시험항목 부서) 확인
		String reqState = (String) egovMap.get("reqState");
		if("L09020".equals(reqState)){
			Integer notLabCnt = ar01DAO.selectNotLabCnt(egovMap);
			if(notLabCnt > 0){
				egovMap.put("reqState", "L09010");
				reqVO.setMessage("RECPT_DEPT_FAILTE");
			}
		}

		reqVO.setReqNo(ar01DAO.saveArReq(egovMap));

		if("L09020".equals(reqState) &&  !"RECPT_DEPT_FAILTE".equals(reqVO.getMessage())){
			@SuppressWarnings("unchecked")
			List<ArSmpVO> smpLablLst = (List<ArSmpVO>) egovMap.get("smpLablLst");
			if(smpLablLst != null && smpLablLst.size() > 0){
				ar01DAO.insertLabelReq(egovMap);
			}
		}

		//Audit
		/*egovMap.put("chngTx", "실험");
		egovMap.put("chngCud", (Strings.isEmpty(reqNo)?"C":"U"));
		egovMap.put("chngCls", CommonUtil.whosCallMeController(new Throwable().getStackTrace()));
		sm12Service.insertHist(egovMap, "Y","Y","N","N", 1);*/
		return reqVO;
	}

	@Override
	public ArReqVO saveArSmp(ArReqVO arReqVO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		ar01DAO.saveArSmp(egovMap);
		//시료구분 update
		if(egovMap.get("sampleInfoSe") != null && !"".equals(egovMap.get("sampleInfoSe")))
			ar01DAO.updateArReqSampleInfoSe(egovMap);
		if("2".equals(arReqVO.getReqFeeType())){
			Integer reqFee = ar01DAO.selectItmFeeSUm(egovMap);
			egovMap.put("reqFee", reqFee);
			ar01DAO.updateReqFee(egovMap);
			arReqVO.setReqFee(reqFee);
		}

		//Audit
		/*String reqYn = ("2".equals(arReqVO.getReqFeeType()))?"Y":"N";
		egovMap.put("userId", arReqVO.getChngId());
		egovMap.put("userIp", arReqVO.getUserIp());
		egovMap.put("chngTx", "실험");
		egovMap.put("chngCls", CommonUtil.whosCallMeController(new Throwable().getStackTrace()));
		sm12Service.insertHist(egovMap, reqYn,"Y","N","N", null);*/


		arReqVO.setMessage("SUCESS");
		return arReqVO;
	}

	@Override
	public ArReqVO saveArItm(ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);

		ar01DAO.saveArItm(egovMap);
		arReqVO.setItmCnt(ar01DAO.selectTotalItmCnt(egovMap));
		if("2".equals(arReqVO.getReqFeeType())){
			Integer reqFee = ar01DAO.selectItmFeeSUm(egovMap);
			egovMap.put("reqFee", reqFee);
			ar01DAO.updateReqFee(egovMap);
			arReqVO.setReqFee(reqFee);
		}

		//Audit
		/*egovMap.put("userId", arReqVO.getChngId());
		egovMap.put("userIp", arReqVO.getUserIp());
		String reqYn = ("2".equals(arReqVO.getReqFeeType()))?"Y":"N";
		egovMap.put("chngTx", "실험");
		egovMap.put("chngCls", CommonUtil.whosCallMeController(new Throwable().getStackTrace()));
		egovMap.put("chngCud", "");
		sm12Service.insertHist(egovMap, reqYn, "N", "Y", "N", null);*/

		return arReqVO;
	}

	@Override
	public ArReqVO deleteArSmp(ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		ar01DAO.deleteAllItm(egovMap);
		ar01DAO.deleteSmp(egovMap);
		arReqVO.setItmCnt(ar01DAO.selectTotalItmCnt(egovMap));
		if("2".equals(arReqVO.getReqFeeType())){
			Integer reqFee = ar01DAO.selectItmFeeSUm(egovMap);
			egovMap.put("reqFee", reqFee);
			ar01DAO.updateReqFee(egovMap);
			arReqVO.setReqFee(reqFee);
		}

		//Audit
		/*egovMap.put("userId", arReqVO.getChngId());
		egovMap.put("userIp", arReqVO.getUserIp());
		String reqYn = ("2".equals(arReqVO.getReqFeeType()))?"Y":"N";
		egovMap.put("chngTx", "실험");
		egovMap.put("chngCls", CommonUtil.whosCallMeController(new Throwable().getStackTrace()));
		egovMap.put("chngCud", "D");
		sm12Service.insertHist(egovMap, reqYn, "Y", "N", "Y", null);*/

		return arReqVO;
	}


	@Override
	public ArReqVO deleteArItm(ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		ar01DAO.deleteItm(egovMap);
		if("2".equals(arReqVO.getReqFeeType())){
			Integer reqFee = ar01DAO.selectItmFeeSUm(egovMap);
			egovMap.put("reqFee", reqFee);
			ar01DAO.updateReqFee(egovMap);
			arReqVO.setReqFee(reqFee);
		}

		//Audit
		/*egovMap.put("userId", arReqVO.getChngId());
		egovMap.put("userIp", arReqVO.getUserIp());
		String reqYn = ("2".equals(arReqVO.getReqFeeType()))?"Y":"N";
		egovMap.put("chngTx", "실험");
		egovMap.put("chngCls", CommonUtil.whosCallMeController(new Throwable().getStackTrace()));
		egovMap.put("chngCud", "D");
		sm12Service.insertHist(egovMap, reqYn,"N", "Y","Y", null);*/

		return arReqVO;
	}

	@Override
	public int insertLabelReq(EgovMap map) {
		return ar01DAO.insertLabelReq(map);
	}

	@Override
	public ArReqVO smpCopy(EgovMap egovMap) throws Exception {
		ArReqVO arReqVO = new ArReqVO();
		String reqFeeType = (String) egovMap.get("reqFeeType");
		arReqVO.setReqFeeType(reqFeeType);
		Integer smpCopyCnt = (Integer) egovMap.get("smpCopyCnt");
		if(smpCopyCnt > 0){
			for(int i=0; i < smpCopyCnt; i++){
				ar01DAO.smpCopy(egovMap);
			}

			if("2".equals(arReqVO.getReqFeeType())){
				Integer reqFee = ar01DAO.selectItmFeeSUm(egovMap);
				egovMap.put("reqFee", reqFee);
				ar01DAO.updateReqFee(egovMap);
				arReqVO.setReqFee(reqFee);
			}
		}

		arReqVO.setMessage("SUCESS");

		return arReqVO;
	}

	@Override
	public void cancleArReq(EgovMap egovMap) throws Exception {
		ar01DAO.updateReqState(egovMap);
	}

	@Override
	public String addSmpsItms(EgovMap egovMap) throws Exception {


		List<ArSmpVO> smpLst =  (List<ArSmpVO>) CommonUtil.convertValue(egovMap.get("smpLst"), new TypeReference<List<ArSmpVO>>(){});
		EgovMap param = new EgovMap();
		ar01DAO.deleteAllItm(egovMap);
		for(ArSmpVO smpVO : smpLst){
			param.put("reqNo", smpVO.getReqNo());
			param.put("smpNo", smpVO.getSmpNo());
			param.put("itmLst", egovMap.get("itmLst"));
			param.put("labDeptCd", egovMap.get("labDeptCd"));
			param.put("srcMenuCd", egovMap.get("srcMenuCd"));
			ar01DAO.insertItms(param);
		}

		return "success";
	}
}
