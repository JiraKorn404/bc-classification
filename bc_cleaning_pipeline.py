import splitfolders

def split_function(
        RAW_DATA_DIR,
        TRANSFORMED_DATA_DIR,
        RANDOM_STATE,
        RATIO,
        GROUP_PREFIX,
        MOVE
):
    splitfolders.ratio(
        input=RAW_DATA_DIR,
        output=TRANSFORMED_DATA_DIR,
        seed=RANDOM_STATE,
        ratio=RATIO,
        group_prefix=GROUP_PREFIX,
        move=MOVE
    )

if __name__ == '__main__':
    split_function(
        RAW_DATA_DIR = 'bloodcell_data_clean',
        TRANSFORMED_DATA_DIR = 'blood_cell_structured',
        RANDOM_STATE = 42,
        RATIO = (0.7, 0.2, 0.1),
        GROUP_PREFIX = None,
        MOVE = False
    )