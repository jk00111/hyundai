package iit.hdwp.cm.controller;

import iit.hdwp.cm.service.Cm01Service;
import iit.hdwp.cm.vo.CodeVO;
import iit.hdwp.sm.vo.MenuVO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

/**
 * 코드 관련
 * */

@Controller
public class Cm01Controller {

	@Autowired
    private Cm01Service cm01Service;

	/**
	 * 상위메뉴 코드 조회
	 * @param CodeVO
	 * @throws Exception
	 * @retrun List<CodeVO>
	 */
	@RequestMapping("/cm01/selectUpMenuList.hdwp")
	@ResponseBody
	public List<CodeVO> selectUpMenuList(MenuVO menuVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(menuVO);
		return cm01Service.selectUpMenuList(map);
	}

	/**
	 * 상위메뉴 코드 조회
	 * @param CodeVO
	 * @throws Exception
	 * @retrun List<CodeVO>
	 */
	@RequestMapping("/cm01/selectCodeCombo.hdwp")
	@ResponseBody
	public List<CodeVO> selectCodeCombo(CodeVO codeVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(codeVO);
		return cm01Service.selectCodeComboList(map);
	}

	@RequestMapping("/cm01/selectCodeComboPop.hdwp")
	@ResponseBody
	public List<CodeVO> selectCodeComboPop(CodeVO codeVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(codeVO);
		return cm01Service.selectCodeComboPopList(map);
	}

	@RequestMapping("/cm01/selectCodeComboPop2.hdwp")
	@ResponseBody
	public List<CodeVO> selectCodeComboPop2(CodeVO codeVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(codeVO);
		return cm01Service.selectCodeComboPopList2(map);
	}

	//지도점검, 수거유형, 분석항목
	@RequestMapping("/cm01/selectCodeComboPopTk.hdwp")
	@ResponseBody
	public List<CodeVO> selectCodeComboPopTk(CodeVO codeVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(codeVO);
		return cm01Service.selectCodeComboPopTk(map);
	}
	@RequestMapping("/cm01/selectCodeComboPopTk2.hdwp")
	@ResponseBody
	public List<CodeVO> selectCodeComboPopTk2(CodeVO codeVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(codeVO);
		return cm01Service.selectCodeComboPopTk2(map);
	}
	@RequestMapping("/cm01/selectCodeComboPopTk3.hdwp")
	@ResponseBody
	public List<CodeVO> selectCodeComboPopTk3(CodeVO codeVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(codeVO);
		return cm01Service.selectCodeComboPopTk3(map);
	}
	////


	/**
	 * 브랜드 코드 조회
	 * @param CodeVO
	 * @throws Exception
	 * @retrun List<CodeVO>
	 */
	@RequestMapping("/cm01/selectbrand.hdwp")
	@ResponseBody
	public List<CodeVO> selectbrand(CodeVO codeVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(codeVO);
		return cm01Service.selectbrand(map);
	}

	@RequestMapping("/cm01/selectSysim.hdwp")
	@ResponseBody
	public List<CodeVO> selectSysim(CodeVO codeVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(codeVO);
		return cm01Service.selectSysim(map);
	}

	/**
	 * 부서 상위 코드 조회
	 * @param CodeVO
	 * @throws Exception
	 * @retrun List<CodeVO>
	 */
	@RequestMapping("/cm01/selectParentDept.hdwp")
	@ResponseBody
	public List<CodeVO> selectParentDept(CodeVO codeVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(codeVO);
		return cm01Service.selectParentDept(map);
	}

	/**
	 * 부서 코드 조회
	 * @param CodeVO
	 * @throws Exception
	 * @retrun List<CodeVO>
	 */
	@RequestMapping("/cm01/selectDept.hdwp")
	@ResponseBody
	public List<CodeVO> selectDept(CodeVO codeVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(codeVO);
		return cm01Service.selectDept(map);
	}

	/**
	 * 연구소 코드 조회
	 * @param CodeVO
	 * @throws Exception
	 * @retrun List<CodeVO>
	 */
	@RequestMapping("/cm01/selectLabDept.hdwp")
	@ResponseBody
	public List<CodeVO> selectLabDept(CodeVO codeVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(codeVO);
		return cm01Service.selectLabDept(map);
	}

	/**
	 * 코드 목록(여러건)
	 * @param CodeVO
	 * @throws Exception
	 * @retrun List<CodeVO>
	 */
	@RequestMapping(value="/cm01/selectCodeList.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public List<CodeVO> selectCodeList(@RequestBody CodeVO codeVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(codeVO);
		return cm01Service.selectCodeList(map);
	}

}
