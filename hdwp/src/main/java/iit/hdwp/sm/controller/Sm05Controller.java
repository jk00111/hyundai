package iit.hdwp.sm.controller;

import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.sm.service.Sm05Service;
import iit.hdwp.sm.vo.BrandMstVO;
import iit.hdwp.sm.vo.BrandVO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Sm05Controller {

	@Autowired
    private Sm05Service sm05Service;

	/**
	 * 브랜드마스터관리 화면 이동
	 * @return "/sm/sm02"
	 * @exception Exception
	 */
    @RequestMapping(value="sm/sm05.hdwp")
    public String sm05() throws Exception {
        return "/sm/sm0501M";
    }

    /**
	 * 브랜드관리 팝업
	 * @return "/sm/pop/sm0502P"
	 * @exception Exception
	 */
    @RequestMapping(value="sm/sm0502P.hdwp")
    public String sm0502P() throws Exception {
    	return "/sm/pop/sm0502P";
    }

    /**
	 * 브랜드마스터관리 목록 조회
	 *
	 * @param MenuVO
	 * @return List<BrandMstVO>
	 * @throws Exception
	 * @retrun List<BrandMstVO>
	 */
	@RequestMapping(value="sm/selectBrandMstList.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public List<BrandMstVO> selectBrandMstList(HttpServletRequest request, @RequestBody BrandMstVO brandMstVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(brandMstVO);
		return sm05Service.selectBrandMstList(egovMap);
	}

	/**
	 * 브랜드관리 목록 조회
	 *
	 * @param MenuVO
	 * @return List<BrandMstVO>
	 * @throws Exception
	 * @retrun List<BrandMstVO>
	 */
	@RequestMapping("sm/selectBrandList.hdwp")
	@ResponseBody
	public List<BrandVO> selectBrandList(HttpServletRequest request, BrandVO brandVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(brandVO);
		return sm05Service.selectBrandList(egovMap);
	}

	/**
	 * 브랜드마스터관리 저장
	 *
	 * @param MenuVO
	 * @return List<MenuVO>
	 * @throws Exception
	 * @retrun List<MenuVO>
	 */
	@RequestMapping("sm/saveBrandMst.hdwp")
	@ResponseBody
	public int saveBrandMst(HttpServletRequest request, BrandMstVO brandMstVO) throws Exception {
		UserInfoVO session = SessionCheck.getSession(request);
		EgovMap egovMap = CommonUtil.voToEgovMap(brandMstVO);
		egovMap.put("updateId", session.getUserId());
		return sm05Service.saveBrandMst(egovMap);
	}

	/**
	 * 브랜드마스터관리 저장(점담당)
	 *
	 * @param MenuVO
	 * @return List<MenuVO>
	 * @throws Exception
	 * @retrun List<MenuVO>
	 */
	@RequestMapping(value="sm/saveBrandMstBrofc.hdwp")
	@ResponseBody
	public int saveBrandMstBrofc(HttpServletRequest request, BrandMstVO brandMstVO) throws Exception {
		UserInfoVO session = SessionCheck.getSession(request);
		EgovMap egovMap = CommonUtil.voToEgovMap(brandMstVO);
		egovMap.put("updateId", session.getUserId());
		return sm05Service.saveBrandMstBrofc(egovMap);
	}

	/**
	 * 브랜드 저장
	 *
	 * @param MenuVO
	 * @return List<MenuVO>
	 * @throws Exception
	 * @retrun List<MenuVO>
	 */
	@RequestMapping(value="sm/saveBrand.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int saveBrand(HttpServletRequest request, BrandVO brandVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(brandVO);
		System.out.println(egovMap);
		return sm05Service.saveBrand(egovMap);
	}
	/**
	 * 고위험군 목록 조회
	 */
	@RequestMapping(value="sm/selectHighRiskList.hdwp")
	@ResponseBody
	public List<EgovMap> selectHighRiskList(HttpServletRequest request, @RequestBody EgovMap map) throws Exception {
		return sm05Service.selectHighRiskList(map);
	}
	/**
	 * 선택한 고위험군 목록 조회
	 */
	@RequestMapping(value="sm/selectedHighRiskList.hdwp")
	@ResponseBody
	public List<EgovMap> selectedHighRiskList(HttpServletRequest request, @RequestBody EgovMap map) throws Exception {
		return sm05Service.selectedHighRiskList(map);
	}
	/**
	 * 선택한 고위험군 저장
	 */
	@RequestMapping(value="sm/saveHighRisk.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int saveHighRisk(HttpServletRequest request, @RequestBody EgovMap map) throws Exception {
		return sm05Service.saveHighRisk(map);
	}
	/**
	 * 기존 선택한 고위험군 삭제
	 */
	@RequestMapping(value="sm/delHighRisk.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int delHighRisk(HttpServletRequest request, @RequestBody EgovMap map) throws Exception {
		return sm05Service.delHighRisk(map);
	}
	/**
	 * 고위험군 목록 조회
	 */
	@RequestMapping(value="sm/selectHighRiskList2.hdwp")
	@ResponseBody
	public List<EgovMap> selectHighRiskList2(HttpServletRequest request, @RequestBody EgovMap map) throws Exception {
		return sm05Service.selectHighRiskList2(map);
	}
}
