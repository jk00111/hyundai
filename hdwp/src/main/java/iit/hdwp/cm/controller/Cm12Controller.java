package iit.hdwp.cm.controller;

import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import iit.hdwp.cm.service.Cm12Service;
import iit.hdwp.cm.vo.Cm12VO;
import iit.hdwp.util.CommonUtil;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Cm12Controller {
	@Autowired
	private Cm12Service cm12Service;

	@Resource(name = "propertiesService")
	protected EgovPropertyService propertyService;

	/**
	 * 브랜드관리 팝업
	 * @return "/cm/pop/cm1201P"
	 * @exception Exception
	 */
    @RequestMapping(value="cm/cm1201P.hdwp")
    public String sc0302P() throws Exception {
    	return "/cm/pop/cm1201P";
    }

	/**
	 * 사업장찾기 팝업
	 * @return "/cm/pop/cm1201P"
	 * @exception Exception
	 */
    @RequestMapping(value="cm/cm1202P.hdwp")
    public String cm1202P() throws Exception {
    	return "/cm/pop/cm1202P";
    }

	/**
	 * 이물질찾기 팝업
	 * @return "/cm/pop/cm1201P"
	 * @exception Exception
	 */
    @RequestMapping(value="cm/cm1203P.hdwp")
    public String cm1203P() throws Exception {
    	return "/cm/pop/cm1203P";
    }

    /**
	 * 브랜드 조회
	 *
	 * @param Cm12VO
	 * @return List<Cm12VO>
	 * @throws Exception
	 * @retrun List<Cm12VO>
	 */
	@RequestMapping("cm/selectBrandList.hdwp")
	@ResponseBody
	public List<Cm12VO> selectBrandList(HttpServletRequest request, Cm12VO cm12VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm12VO);
		return cm12Service.selectBrandList(egovMap);
	}

	@RequestMapping("cm/selectBizplcList.hdwp")
	@ResponseBody
	public List<Cm12VO> selectBizplcList(HttpServletRequest request, Cm12VO cm12VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm12VO);
		return cm12Service.selectBizplcList(egovMap);
	}

	@RequestMapping("cm/selectFgnList.hdwp")
	@ResponseBody
	public List<Cm12VO> selectFgnList(HttpServletRequest request, Cm12VO cm12VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm12VO);
		return cm12Service.selectFgnList(egovMap);
	}
}
