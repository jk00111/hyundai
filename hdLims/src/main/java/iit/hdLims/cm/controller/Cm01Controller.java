package iit.hdLims.cm.controller;

import iit.hdLims.cm.service.Cm01Service;
import iit.hdLims.cm.vo.CodeVO;
import iit.hdLims.cm.vo.MenuVO;
import iit.hdLims.util.CommonUtil;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Cm01Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm01Service cm01Service;

	/**
	 * 상위메뉴 코드 조회
	 * @param CodeVO
	 * @throws Exception
	 * @retrun List<CodeVO>
	 */
	@RequestMapping("/cm01/selectUpMenuList.lims")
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
	@RequestMapping("/cm01/selectCodeCombo.lims")
	@ResponseBody
	public List<CodeVO> selectCodeCombo(CodeVO codeVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(codeVO);
		return cm01Service.selectCodeComboList(map);
	}

	/**
	 * 브랜드 코드 조회
	 * @param CodeVO
	 * @throws Exception
	 * @retrun List<CodeVO>
	 */
	@RequestMapping("/cm01/selectbrand.lims")
	@ResponseBody
	public List<CodeVO> selectbrand(CodeVO codeVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(codeVO);
		return cm01Service.selectbrand(map);
	}

	/**
	 * 부서 상위 코드 조회
	 * @param CodeVO
	 * @throws Exception
	 * @retrun List<CodeVO>
	 */
	@RequestMapping("/cm01/selectParentDept.lims")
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
	@RequestMapping("/cm01/selectDept.lims")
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
	@RequestMapping("/cm01/selectLabDept.lims")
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
	@RequestMapping(value="/cm01/selectCodeList.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<CodeVO> selectCodeList(@RequestBody CodeVO codeVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(codeVO);
		return cm01Service.selectCodeList(map);
	}

	/**
	 * 의뢰(접수) 부서 목록
	 * @param CodeVO
	 * @throws Exception
	 * @retrun List<CodeVO>
	 */
	@RequestMapping(value="/cm01/selectListLabDept.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<CodeVO> selectListLabDept(CodeVO codeVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(codeVO);
		return cm01Service.selectListLabDept(map);
	}

	/**
	 * 연구소부서 사용자 목록
	 * @param CodeVO
	 * @throws Exception
	 * @retrun List<CodeVO>
	 */
	@RequestMapping(value="/cm01/selectListLabUsers.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<CodeVO> selectListLabUsers(CodeVO codeVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(codeVO);
		return cm01Service.selectListLabUsers(map);
	}

	/**
	 * 유형 대분류(식약처, 자사)
	 * @param CodeVO
	 * @throws Exception
	 * @retrun List<CodeVO>
	 */
	@RequestMapping(value="/cm01/selectListPrdBigOrder.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<CodeVO> selectlistPrdlstBigOrder(CodeVO codeVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(codeVO);
		return cm01Service.selectListPrdBigOrder(map);
	}

}
