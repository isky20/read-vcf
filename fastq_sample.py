from pathlib import Path

class Sample:
    def __init__(self, name, fastq_files):
        self.name = name
        self.fastq_files = [Path(f) for f in fastq_files]

    @classmethod
    def from_row(cls, row):
        """Alternative constructor from a sample sheet row."""
        return cls(row["name"], [row["r1"], row["r2"]])

    @staticmethod
    def is_fastq(path):
        """Helper that needs no class or instance data."""
        return str(path).endswith((".fq", ".fastq", ".fq.gz", ".fastq.gz"))

    def missing_files(self):
        return [f for f in self.fastq_files if not f.exists()]

    def files_exist(self):
        return not self.missing_files()


if __name__ == "__main__":
    row = {
        "name": "sample1",
        "r1": "sample1_R1.fastq.gz",
        "r2": "sample1_R2.fastq.gz",
    }
    sample = Sample.from_row(row)

    print("Name:", sample.name)
    print("Is FASTQ:", Sample.is_fastq(row["r1"]))
    print("Files exist:", sample.files_exist())
    print("Missing:", [str(f) for f in sample.missing_files()])
