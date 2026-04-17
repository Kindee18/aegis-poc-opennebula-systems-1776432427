import pytest
from src.main import deploy_model, fine_tune_model


def test_deploy_model():
    assert deploy_model("test_model") == True


def test_fine_tune_model():
    assert fine_tune_model("test_model", "dummy_path") == True