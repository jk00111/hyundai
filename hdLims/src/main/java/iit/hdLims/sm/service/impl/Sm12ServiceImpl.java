package iit.hdLims.sm.service.impl;

import iit.hdLims.ar.vo.ArItmVO;
import iit.hdLims.ar.vo.ArLabDeptVO;
import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.ar.vo.ArSmpVO;
import iit.hdLims.sm.dao.Sm12DAO;
import iit.hdLims.sm.service.Sm12Service;
import iit.hdLims.sm.vo.Sm12VO;
import iit.hdLims.util.CommonUtil;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.apache.logging.log4j.util.Strings;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.MapperFeature;
import com.fasterxml.jackson.databind.ObjectMapper;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sm12ServiceImpl extends EgovAbstractServiceImpl implements Sm12Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sm12DAO sm12DAO;

	/**
	 * String chngTx  : 업무 단위 명
	 * String chngCls : 호출 Controller.method
	 * String reqYn   : 의뢰 저장 여부
	 * String smpYn   : 시료 저장 여부
	 * String itmYn   : 항목 저장 여부
	 * 접수부서, 반복실험결과 등 전체삭제 전체등록 로직 같은 경우 U를 표기할 수 없어 C로 지정
	 */
	@Override
	public void insertHist(EgovMap param, String reqYn, String smpYn, String itmYn, String DelYn, Integer etc) throws Exception {
		//ArReqVO reqVO = (ArReqVO) CommonUtil.mapToObject(param, ArReqVO.class);
		//try{
			ObjectMapper m = new ObjectMapper();
			m.disable(MapperFeature.DEFAULT_VIEW_INCLUSION);
			EgovMap histMap = new EgovMap();

			Object reqNo   = (Object) param.get("reqNo");
			String userId  = (String) param.get("userId");
			String userIp  = (String) param.get("userIp");
			String chngTx  = (String) param.get("chngTx");
			String chngCls = (String) param.get("chngCls");
			String chngCud = (String) param.get("chngCud");
			if("Y".equals(reqYn)){
				histMap = convertReqHistMap(param, chngTx, chngCud);
				histMap.put("chngTalbe", "AR_REQ");
				sm12DAO.insertHist(histMap);
			}
			histMap.clear();
			if("Y".equals(smpYn)){
				List<ArSmpVO> smpLst =  (List<ArSmpVO>) CommonUtil.convertValue(param.get("smpLst"), new TypeReference<List<ArSmpVO>>(){});
				histMap.put("chngTable", "AR_SMP");
				for(ArSmpVO vo : smpLst){
					vo.setReqNo(reqNo.toString());
					if(Strings.isNotEmpty(vo.getSmpNo())){
						chngCud = (vo.getSmpNo() == null)?"C":"U";
						if ("Y".equals(DelYn)) {
							chngCud ="D";
						}
						histMap = convertHistMap(histMap, vo, chngTx, userId, userIp, chngCls, chngCud);
						sm12DAO.insertHist(histMap);
					}
				}
			}
			histMap.clear();
			if("Y".equals(itmYn)){
				List<ArItmVO> itmLst =  (List<ArItmVO>) CommonUtil.convertValue(param.get("itmLst"), new TypeReference<List<ArItmVO>>(){});
				histMap.put("chngTable", "AR_ITM");
				for(ArItmVO vo : itmLst){
					vo.setReqNo(reqNo.toString());
					chngCud = (vo.getItmSeq() == null)?"C":"U";
					if ("Y".equals(DelYn)) {
						chngCud ="D";
					}
					histMap = convertHistMap(histMap, vo, chngTx, userId, userIp, chngCls, chngCud);
					sm12DAO.insertHist(histMap);

				}
			}

			histMap.clear();

			if(etc != null){
				switch (etc) {
					case 1:
						List<ArLabDeptVO> labLst =  (List<ArLabDeptVO>) CommonUtil.convertValue(param.get("labLst"), new TypeReference<List<ArLabDeptVO>>(){});
						histMap.put("chngTable", "AR_REQ_LAB");
						for(ArLabDeptVO vo : labLst){
							vo.setReqNo(reqNo.toString());
							chngCud = "C";
							histMap = convertHistMap(histMap, vo, chngTx, userId, userIp, chngCls, chngCud);
							sm12DAO.insertHist(histMap);
						}
						break;
					default:
						break;
				}
			}

		/*}catch(Exception e){
			log.debug("AUDIT ERROR : "+e.getMessage());
		}*/

	}

	private EgovMap convertReqHistMap(EgovMap param, String chngTx, String chngCud) throws JsonProcessingException {
		EgovMap reqMap = new EgovMap();
		ArReqVO reqVO = (ArReqVO) CommonUtil.mapToObject(param, ArReqVO.class);
		reqMap.put("chngId", param.get("userId"));
		reqMap.put("chngCud", chngCud);
		reqMap.put("chngCls", (String)param.get("chngCls"));
		reqMap.put("chngCn", CommonUtil.objectToJsonViewString(reqVO, "N"));
		reqMap.put("chngIp", param.get("userIp"));
		reqMap.put("chngTx", chngTx);
		reqMap.put("keyValues", CommonUtil.objectToJsonViewString(reqVO, "Y"));
		reqMap.put("etc", param.get("etc"));
		return reqMap;
	}

	private EgovMap convertHistMap(EgovMap histMap, Object obj, String chngTx, String userId, String userIp, String chngCls, String chngCud) throws JsonProcessingException {
		histMap.put("chngId", userId);
		histMap.put("chngCud", chngCud);
		histMap.put("chngCls", chngCls);
		histMap.put("chngCn", CommonUtil.objectToJsonViewString(obj, "N"));
		histMap.put("chngIp", userIp);
		histMap.put("chngTx", chngTx);
		histMap.put("keyValues", CommonUtil.objectToJsonViewString(obj, "Y"));
		return histMap;
	}

	private EgovMap removeCmmMap(EgovMap param, String[] removeKey){
		EgovMap hisParam = new EgovMap();
		hisParam.putAll(param);

		String[] removeField = {"createId", "createDate", "message", "srcMenuCd", "updateId", "updateDate", "chngId", };
		String[] removeFields = null;
		if(removeKey == null){
			removeFields = removeField;
		}else{
			removeFields = StringUtils.concatenateStringArrays(removeKey, removeField);
		}

		for(String field : removeFields){
			hisParam.remove(field);
		}

		return hisParam;
	}

	@Override
	public List<Sm12VO> selectListAudittrail(EgovMap egovMap) throws Exception {
		return sm12DAO.selectListAudittrail(egovMap);
	}

	@Override
	public int auditTrail(EgovMap map) {
		return sm12DAO.auditTrail(map);
	}

}
