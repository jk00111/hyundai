package iit.hdLims.sm.service.impl;

import iit.hdLims.ar.vo.ArItmVO;
import iit.hdLims.ar.vo.ArLabDeptVO;
import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.ar.vo.ArSmpVO;
import iit.hdLims.sm.dao.Sm12DAO;
import iit.hdLims.sm.dao.Sm13DAO;
import iit.hdLims.sm.service.Sm12Service;
import iit.hdLims.sm.service.Sm13Service;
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
public class Sm13ServiceImpl extends EgovAbstractServiceImpl implements Sm13Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sm13DAO sm13DAO;

	@Override
	public ArReqVO selectArReq(EgovMap map) throws Exception {
		ArReqVO arReqVO = new ArReqVO();//ar01DAO.selectArReq(map);
		String reqNo = (String) map.get("reqNo");
		if(Strings.isNotEmpty(reqNo)){
			arReqVO = (ArReqVO) CommonUtil.mapToObject(sm13DAO.selectArReq(map), ArReqVO.class) ;
		}

		arReqVO.setLabLst(sm13DAO.selectListArLabDept(map));
		arReqVO.setScrInfoLst(sm13DAO.selectListScrInfo(map));

		return arReqVO;
	}


	@Override
	public List<ArReqVO> selectListReq(EgovMap egovMap) throws Exception {
		return sm13DAO.selectListArReq(egovMap);
	}

	@Override
	public ArReqVO saveArReq(EgovMap egovMap) throws Exception {
		ArReqVO reqVO = new ArReqVO();
		String reqNo = (String)egovMap.get("reqNo");

		// 수수료 타입이 항목수수료인경우 에만 항목 수수료 SUM 값을 업데이트
		String reqFeeType = (String) egovMap.get("reqFeeType");
		if("2".equals(reqFeeType)){
			Integer reqFee = sm13DAO.selectItmFeeSUm(egovMap);
			egovMap.put("reqFee", reqFee);
			reqVO.setReqFee(reqFee);
		}



		reqVO.setReqNo(sm13DAO.saveArReq(egovMap));




		return reqVO;
	}


}
